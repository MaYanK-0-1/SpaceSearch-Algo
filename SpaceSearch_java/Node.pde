class Node{
  PVector pt;
  ArrayList<PVector> targets;
  int hue;
  Node(PVector p){
    targets=new ArrayList<PVector>();
  pt=p;
  hue=0;

}
void update(){
  if(targets.size()==0){
  return;
}
PVector dest=new PVector(0,0);
for(PVector p:targets){
PVector diff=PVector.sub(p,pt);
float d=diff.mag();
diff.normalize();
diff.mult(1.0/pow(d,1.0));
dest.add(diff);
}
dest.normalize();
dest.mult(speed);
//dest.add(PVector.random2D().mult(3));
Node temp=new Node(PVector.add(pt,dest));
temp.hue=(hue+2)%360;
nodes.add(temp);
targets.clear();
}
void display(){
  fill(hue,100,100);
circle(pt.x,pt.y,15);
}
}
