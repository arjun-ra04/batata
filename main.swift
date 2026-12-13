import Cocoa
typealias P = NSPoint
let ink=0x523625, fur=0xd58b4b, stripe=0xa85a2a, milk=0xfff4df, pink=0xf38c80
func color(_ n:Int)->NSColor { NSColor(srgbRed:Double(n>>16)/255,green:Double(n>>8&255)/255,blue:Double(n&255)/255,alpha:1) }
func paint(_ p:NSBezierPath,_ c:Int,_ w:Double=0){
 color(c).setFill(); p.fill()
 if w>0 {color(ink).setStroke();p.lineWidth=w;p.lineJoinStyle = .round;p.stroke()}
}
func oval(_ x:Double,_ y:Double,_ w:Double,_ h:Double,_ c:Int,_ edge:Double=0){
 paint(NSBezierPath(ovalIn:NSRect(x:x-w/2,y:y-h/2,width:w,height:h)),c,edge)
}
func path(_ a:[Double])->NSBezierPath{
 let p=NSBezierPath();p.move(to:P(x:a[0],y:a[1]))
 var i=2
 while i+5<a.count {p.curve(to:P(x:a[i+4],y:a[i+5]),controlPoint1:P(x:a[i],y:a[i+1]),controlPoint2:P(x:a[i+2],y:a[i+3]));i+=6}
 return p
}
func line(_ a:[Double],_ c:Int,_ w:Double){
 let p=path(a);p.lineCapStyle = .round;p.lineWidth=w;color(c).setStroke();p.stroke()
}
func group(_ x:Double,_ y:Double,_ sx:Double=1,_ sy:Double=1,_ angle:Double=0,_ draw:()->Void){
 NSGraphicsContext.saveGraphicsState()
 var a=AffineTransform();a.translate(x:x,y:y);a.rotate(byDegrees:angle);a.scale(x:sx,y:sy);(a as NSAffineTransform).concat()
 draw();NSGraphicsContext.restoreGraphicsState()
}
func photo(_ name:String)->CGImage {
 let url=Bundle.main.url(forResource:name,withExtension:"png")!
 return CGImageSourceCreateImageAtIndex(CGImageSourceCreateWithURL(url as CFURL,nil)!,0,nil)!
}
let loaf=photo("loaf"), asleep=photo("asleep"), reference=photo("reference")
func show(_ img:CGImage,_ x:Double,_ y:Double,_ width:Double){
 let h=width*Double(img.height)/Double(img.width)
 let c=NSGraphicsContext.current!.cgContext
 c.saveGState();c.interpolationQuality = .high
 c.translateBy(x:x,y:y+h);c.scaleBy(x:1,y:-1)
 c.draw(img,in:CGRect(x:0,y:0,width:width,height:h));c.restoreGState()
}
func cat(_ t:Double,_ jump:Double,_ sleep:Bool,_ peek:Bool,_ icon:Bool=false){
 if peek || icon {
 group(90,111,0.208,0.208){
 group(-580,-495){
 let mask=path([402,392,436,271,419,288,458,248,479,176,493,109,512,96,543,112,548,184,565,225,589,240,606,245,639,263,690,238,741,216,765,224,774,258,739,316,708,353,688,387,722,449,705,473,655,507,439,511,402,392])
 mask.close();mask.addClip();show(reference,0,0,942)
 }}
 } else {
 let img=sleep ? asleep:loaf
 let h=176*Double(img.height)/Double(img.width)
 group(90,111,1,1+0.009*sin(t*2.2),jump*4){show(img,-88,-h,176)}
 }
}
if CommandLine.arguments.contains("--art"){
 try! FileManager.default.createDirectory(atPath:"Cat.iconset",withIntermediateDirectories:true)
 func render(_ n:Int,_ file:String,_ preview:Bool=false){
 let b=NSBitmapImageRep(bitmapDataPlanes:nil,pixelsWide:n,pixelsHigh:preview ? 320:n,bitsPerSample:8,samplesPerPixel:4,hasAlpha:true,isPlanar:false,colorSpaceName:.deviceRGB,bytesPerRow:0,bitsPerPixel:0)!
 NSGraphicsContext.saveGraphicsState();NSGraphicsContext.current=NSGraphicsContext(bitmapImageRep:b)
 let k=Double(n)/(preview ? 180:96)
 group(0,preview ? 320:Double(n),k,-k){
 if preview { NSColor.white.setFill();NSRect(x:0,y:40,width:180,height:40).fill()
 for i in 0...2 { group(Double(i)*60,40,1/3,1/3){cat(1,0,i==1,i==2)} }
 group(0,0){color(0x202028).setFill();NSRect(x:0,y:0,width:180,height:40).fill()}
 for i in 0...2 { group(Double(i)*60,0,1/3,1/3){cat(1,0,i==1,i==2)} }
 }
 else {paint(NSBezierPath(roundedRect:NSRect(x:4,y:4,width:88,height:88),xRadius:20,yRadius:20),0x215446)
 group(-42,-25){cat(1,0,false,false,true)}}
 }
 NSGraphicsContext.restoreGraphicsState()
 try! b.representation(using:.png,properties:[:])!.write(to:URL(fileURLWithPath:file))
 }
 for n in [16,32,128,256,512] {for m in 1...2 {render(n*m,"Cat.iconset/icon_\(n)x\(n)\(m==2 ? "@2x":"").png")}}
 render(720,"Batata.png",true);exit(0)
}
func covers(_ f:CGRect,_ size:CGSize)->Bool {
 let inner=CGRect(origin:.zero,size:size).insetBy(dx:3,dy:3)
 return f.contains(inner)
}
func yawning(_ elapsed:Double)->Double {
 guard elapsed>=0 && elapsed<2.6 else {return 0}
 let u=min(1,elapsed/0.32,(2.6-elapsed)/0.42)
 return u*u*(3-2*u)
}
if CommandLine.arguments.contains("--test"){
 let size=CGSize(width:1512,height:982)
 precondition(covers(CGRect(origin:.zero,size:size),size))
 precondition(!covers(CGRect(x:0,y:37,width:1512,height:945),size))
 precondition(!covers(CGRect(x:1512,y:0,width:1512,height:982),size))
 precondition(yawning(-1)==0 && yawning(1)==1 && yawning(3)==0)
 print("Screen geometry and yawn timing passed");exit(0)
}
let app=NSApplication.shared
func now()->Double {ProcessInfo.processInfo.systemUptime}
class Pet:NSView {

 var t=1.0, air=0.0, nap=false, heart=0.0, scale=1.0
 var start=P.zero, base=P.zero, dragging=false
 let sprite=CALayer(), yawner=CALayer(), yawnImage=photo("yawn")
 var yawnAt=Double.infinity
 var residual=P.zero
 var right=false, landed = -1.0, launch=0.0, offset=0.0
 let leap=photo("leap")
 lazy var portrait:CGImage = {
 let c=CGContext(data:nil,width:540,height:360,bitsPerComponent:8,bytesPerRow:0,space:CGColorSpaceCreateDeviceRGB(),bitmapInfo:CGImageAlphaInfo.premultipliedLast.rawValue)!
 NSGraphicsContext.saveGraphicsState()
 NSGraphicsContext.current=NSGraphicsContext(cgContext:c,flipped:false)
 group(0,360,3,-3){cat(0,0,false,true)}
 NSGraphicsContext.restoreGraphicsState()
 return c.makeImage()!
 }()
 func prepare(){
 wantsLayer=true
 layer!.addSublayer(sprite)
 layer!.addSublayer(yawner)
 yawner.anchorPoint=CGPoint(x:0.5,y:0);yawner.contents=yawnImage
 yawner.minificationFilter = .trilinear
 sprite.anchorPoint=CGPoint(x:0.5,y:0)
 sprite.minificationFilter = .trilinear
 for img in [loaf,asleep,leap,portrait] {_ = img.dataProvider?.data}
 }
 func pose(){
 let flying=air>0.18, peek=t<heart && !flying
 let img=flying ? leap : peek ? portrait : nap ? asleep:loaf
 let w=(flying ? 210.0:peek ? 180:176)*scale
 let h=w*Double(img.height)/Double(img.width)
 let elapsed=t-landed
 let bounce=elapsed<0.35 ? sin(elapsed*23)*exp(-elapsed*10):0
 if !nap {yawnAt = .infinity}
 else if yawnAt.isInfinite || t>yawnAt+2.6 {yawnAt=t+Double.random(in:40...85)}
 let amount=nap && !peek ? yawning(t-yawnAt):0
 let breathing=sin(t*(nap ? 1.8:2.6))*0.008
 let tilt=flying ? -0.17*cos(launch * .pi) : peek ? 0.08*sin(t*8) : 0
 CATransaction.begin();CATransaction.setDisableActions(true)
 sprite.contents=img
 sprite.bounds=CGRect(x:0,y:0,width:w,height:h)
 sprite.position=P(x:bounds.midX+residual.x,y:(9+air*11)*scale+offset+residual.y)
 var a=CGAffineTransform(scaleX:right && !peek ? -1:1,y:1)
 a=a.rotated(by:tilt).scaledBy(x:1+0.05*bounce,y:1+breathing-0.16*bounce)
 sprite.setAffineTransform(a)
 sprite.opacity=Float(1-amount)
 yawner.opacity=Float(amount)
 yawner.bounds=CGRect(x:0,y:0,width:w,height:w*Double(yawnImage.height)/Double(yawnImage.width))
 yawner.position=sprite.position;yawner.setAffineTransform(a)
 CATransaction.commit()
 }
 override func acceptsFirstMouse(for event:NSEvent?)->Bool {true}
 override func mouseDown(with event:NSEvent){
 buddy.bursts=0;start=NSEvent.mouseLocation;base=buddy.pos;dragging=true;buddy.duration=0;air=0;nap=false
 }
 override func mouseDragged(with event:NSEvent){
 let p=NSEvent.mouseLocation
 buddy.pos=buddy.limit(P(x:base.x+p.x-start.x,y:base.y+p.y-start.y));buddy.place()
 }
 override func mouseUp(with event:NSEvent){
 dragging=false;heart=t+1.2;pose();buddy.next=t+Double.random(in:30...60);needsDisplay=true
 }
 override func rightMouseDown(with event:NSEvent){NSMenu.popUpContextMenu(buddy.menu,with:event,for:self)}
}
class Buddy:NSObject {
 let pet=Pet(), menu=NSMenu(), item=NSStatusBar.system.statusItem(withLength:NSStatusItem.squareLength)
 let panel=NSPanel(contentRect:.zero,styleMask:[.borderless,.nonactivatingPanel],backing:.buffered,defer:false)
 var pos=P.zero, from=P.zero, to=P.zero, duration=0.0, began=0.0, next=36.0, last=now(), paused=false, rest=false, turn=0
 var screen:NSScreen {NSScreen.screens.first!}
 var floor:Double {screen.visibleFrame.minY+3}
 var ceiling:Double {screen.visibleFrame.maxY-103*pet.scale}
 func limit(_ p:P)->P {
 let r=screen.visibleFrame
 return P(x:min(r.maxX-108*pet.scale,max(r.minX+108*pet.scale,p.x)),y:min(ceiling,max(floor,p.y)))
 }
 func place(){
 let x=pos.x-112*pet.scale,y=pos.y-9*pet.scale
 panel.setFrameOrigin(P(x:x,y:y))
 pet.residual=P(x:x-panel.frame.minX,y:y-panel.frame.minY);pet.pose()
 }
 func size(){
 panel.setContentSize(NSSize(width:224*pet.scale,height:145*pet.scale));pos=limit(pos);place()
 }
 func run(){
 panel.isOpaque=false;panel.backgroundColor = .clear;panel.hasShadow=false;panel.level = .floating
 panel.collectionBehavior=[.canJoinAllSpaces,.fullScreenAuxiliary,.ignoresCycle]
 panel.hidesOnDeactivate=false;panel.contentView=pet;pet.prepare()
 pos=P(x:screen.visibleFrame.midX+170,y:floor);size();panel.orderFrontRegardless()
 item.button?.image=NSImage(systemSymbolName:"pawprint.fill",accessibilityDescription:"Batata")
 item.menu=menu
 for (name,action) in [("Jump over here",#selector(callCat)),("Nap under menu bar",#selector(top)),("Pause",#selector(pauseCat)),("Change size",#selector(resizeCat)),("Click through",#selector(pass)),("Zoomies!",#selector(zoom)),("Chase pointer",#selector(follow)),("Sleepy yawn",#selector(yawnNow)),("Quit Batata",#selector(quit))] {
 let entry=menu.addItem(withTitle:name,action:action,keyEquivalent:"");entry.target=self
 }
 menu.addItem(.separator())
 menu.addItem(withTitle:"Measuring refresh rate…",action:nil,keyEquivalent:"")
 link=pet.displayLink(target:self,selector:#selector(frame(_:)))
 tune()
 link.add(to:.main,forMode:.common)
 }
 var link:CADisplayLink!
 var bursts=0, chase=false, samples=0, stamp=0.0
 var cursor=NSEvent.mouseLocation
 func tune(){
 let hz=Float(max(1,screen.maximumFramesPerSecond))
 link.preferredFrameRateRange=CAFrameRateRange(minimum:min(60,hz),maximum:hz,preferred:hz)
 }
 @objc func frame(_ sender:CADisplayLink){
 let n=sender.targetTimestamp
 if n-stamp>=1 {
 if stamp>0 {menu.items.last?.title="Batata · \(Int((Double(samples)/(n-stamp)).rounded())) updates/s · \(screen.maximumFramesPerSecond) Hz display"}
 stamp=n;samples=0
 }
 samples+=1
 tick(n)
 }
 @objc func zoom(){
 if paused {pauseCat()}
 bursts=3;bound()
 }
 func bound(){
 bursts-=1
 let r=screen.visibleFrame
 let delta=Double.random(in:180...420)*(pos.x<r.midX ? 1 : -1)
 hop(P(x:pos.x+delta,y:pos.y),false)
 }
 @objc func follow(_ sender:NSMenuItem){
 chase.toggle();sender.state=chase ? .on:.off
 cursor=NSEvent.mouseLocation
 if chase {if paused {pauseCat()};pet.nap=false;next=pet.t+5}
 }
 @objc func quit(){app.terminate(nil)}
 @objc func pass(_ sender:NSMenuItem){panel.ignoresMouseEvents.toggle();sender.state=panel.ignoresMouseEvents ? .on:.off}
 @objc func resizeCat(){duration=0;pet.air=0;pet.scale=pet.scale==1 ? 0.72 : pet.scale<1 ? 1.35:1;size()}
 @objc func pauseCat(){paused.toggle();link.isPaused=paused;last=now();menu.item(at:2)?.title=paused ? "Resume":"Pause"}
 @objc func callCat(){if paused {pauseCat()};hop(NSEvent.mouseLocation,false)}
 @objc func top(){bursts=0;if chase {follow(menu.item(at:6)!)};if paused {pauseCat()};hop(P(x:screen.visibleFrame.midX-160,y:ceiling),true)}
 func hop(_ p:P,_ sleepy:Bool){
 pet.heart=0;from=pos;to=limit(p);pet.right=to.x>from.x;began=pet.t;pet.nap=false;rest=sleepy
 duration=0.36+min(0.58,hypot(to.x-pos.x,to.y-pos.y)/1500)
 }
 var full=false, checkAt=0.0, misses=0
 func coversScreen()->Bool {
 guard let pid=NSWorkspace.shared.frontmostApplication?.processIdentifier,
 let windows=CGWindowListCopyWindowInfo([.optionOnScreenOnly,.excludeDesktopElements],kCGNullWindowID) as? [[String:Any]] else {return full}
 for w in windows where w[kCGWindowOwnerPID as String] as? Int32 == pid && w[kCGWindowLayer as String] as? Int == 0 {
 guard let b=w[kCGWindowBounds as String] as? [String:Double],
 let x=b["X"],let y=b["Y"],let width=b["Width"],let height=b["Height"] else {continue}
 if covers(CGRect(x:x,y:y,width:width,height:height),screen.frame.size){return true}
 }
 return false
 }
 func updateSpace(){
 let covered=coversScreen()
 misses=covered ? 0:min(2,misses+1)
 guard covered != full && (covered || misses>=2) else {return}
 full=covered;bursts=0;duration=0;pet.air=0;pet.heart=0
 if full {
 let r=screen.visibleFrame
 pos=limit(P(x:r.maxX-160*pet.scale,y:floor+42*pet.scale))
 pet.right=false;pet.nap=true;pet.yawnAt=pet.t+Double.random(in:18...45)
 panel.orderFrontRegardless()
 } else {
 pet.nap=false;next=pet.t+Double.random(in:30...60);cursor=NSEvent.mouseLocation
 pos=limit(pos)
 }
 place()
 }
 @objc func yawnNow(){
 if paused {pauseCat()}
 duration=0;pet.air=0;bursts=0;pet.heart=0;pet.nap=true;pet.yawnAt=pet.t
 next=pet.t+Double.random(in:90...180)
 }
 func wander(){
 turn+=1

 let r=screen.visibleFrame
 var goal=P(x:Double.random(in:r.minX...r.maxX),y:floor)
 if turn%3==2 {goal.y=ceiling}
 else if turn%3==1,let list=CGWindowListCopyWindowInfo([.optionOnScreenOnly,.excludeDesktopElements],kCGNullWindowID) as? [[String:Any]] {
 for w in list where w[kCGWindowLayer as String] as? Int == 0 {
 guard let b=w[kCGWindowBounds as String] as? [String:Double],let x=b["X"],let y=b["Y"],let width=b["Width"],width>280 else {continue}
 let left=max(r.minX,x),right=min(r.maxX,x+width),ledge=screen.frame.maxY-y
 if right-left>220 && ledge<=ceiling && ledge>floor {
 goal=P(x:Double.random(in:(left+90)...(right-90)),y:ledge);break
 }
 }
 }
 hop(goal,turn%3==2 || Bool.random())
 }
 func tick(_ n:Double){
 let dt=max(0,min(0.1,n-last));last=n
 guard !paused && !pet.dragging else {return}
 pet.t+=dt
 if pet.t>=checkAt {checkAt=pet.t+1;updateSpace()}
 let target=pet.nap && pos.y>=ceiling-1 ? 24*pet.scale:0
 pet.offset+=(target-pet.offset)*(1-exp(-dt*14))
 if duration>0 {
 let u=min(1,(pet.t-began)/duration),v=u*u*(3-2*u)
 pet.launch=u;pet.air=sin(.pi*u)
 let lift=min(155,max(0,ceiling-max(from.y,to.y)))
 pos=limit(P(x:from.x+(to.x-from.x)*v,y:from.y+(to.y-from.y)*v+4*u*(1-u)*lift))
 if u>=1 {
 duration=0;pet.air=0;pet.nap=rest;pet.landed=pet.t
 next=pet.t+(bursts>0 ? 0.19:rest ? Double.random(in:90...180):Double.random(in:30...60))
 }
 place()
 } else if bursts>0 && pet.t>=next {bound()}
 else if full {
 if pet.t>=pet.heart && !pet.nap {pet.nap=true}
 }
 else if chase && !pet.nap && pet.t-pet.landed>0.55 && pet.t>pet.heart {
 let p=NSEvent.mouseLocation
 if screen.visibleFrame.contains(p) && hypot(p.x-cursor.x,p.y-cursor.y)>36 && hypot(p.x-pos.x,p.y-pos.y)>145 {
 cursor=p
 hop(P(x:p.x+(p.x>pos.x ? -115:115)*pet.scale,y:p.y-30*pet.scale),false)
 }
 } else if (!chase || pet.nap) && pet.t>=next {wander()}
 pet.pose()
 }
}
let buddy=Buddy()
app.setActivationPolicy(.accessory)
buddy.run()
app.run()
