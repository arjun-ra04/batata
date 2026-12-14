// Renders App/Assets.xcassets/AppIcon.appiconset from AppIcon.png on Apple's macOS icon grid.
// Run from the repository root: swift appicon.swift
import Cocoa
let source=NSImage(contentsOfFile:"AppIcon.png")!
let folder="App/Assets.xcassets/AppIcon.appiconset"
var images:[[String:String]]=[]
for points in [16,32,128,256,512] {
 for scale in [1,2] {
  let n=points*scale, name="icon_\(points)x\(points)\(scale==2 ? "@2x":"").png"
  let rep=NSBitmapImageRep(bitmapDataPlanes:nil,pixelsWide:n,pixelsHigh:n,bitsPerSample:8,samplesPerPixel:4,hasAlpha:true,isPlanar:false,colorSpaceName:.deviceRGB,bytesPerRow:0,bitsPerPixel:0)!
  NSGraphicsContext.saveGraphicsState();NSGraphicsContext.current=NSGraphicsContext(bitmapImageRep:rep)
  NSGraphicsContext.current!.imageInterpolation = .high
  let k=Double(n)/1024, body=NSRect(x:100*k,y:100*k,width:824*k,height:824*k)
  NSBezierPath(roundedRect:body,xRadius:185*k,yRadius:185*k).addClip()
  source.draw(in:body)
  NSGraphicsContext.restoreGraphicsState()
  try! rep.representation(using:.png,properties:[:])!.write(to:URL(fileURLWithPath:"\(folder)/\(name)"))
  images.append(["idiom":"mac","size":"\(points)x\(points)","scale":"\(scale)x","filename":name])
 }
}
let json:[String:Any]=["images":images,"info":["author":"xcode","version":1]]
try! JSONSerialization.data(withJSONObject:json,options:[.prettyPrinted,.sortedKeys]).write(to:URL(fileURLWithPath:"\(folder)/Contents.json"))
