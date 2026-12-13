use strict;
my $body='';
for my $pair (qw(icp4:16 icp5:32 icp6:64 ic07:128 ic08:256 ic09:512 ic10:1024)){
 my ($id,$n)=split /:/,$pair;
 my $suffix='';
 if($n==64 || $n==1024){$n/=2;$suffix='@2x'}
 open my $file,'<',"Cat.iconset/icon_${n}x${n}$suffix.png" or die;
 local $/; my $png=<$file>;
 $body.=pack('a4N',$id,8+length $png).$png;
}
print pack('a4N','icns',8+length $body).$body;
