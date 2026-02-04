ArrayList<Attractor> attracts;
ArrayList<Node> nodes;
float range=1000;
float speed=5;
float kill =20;
void setup(){
  size(800,700);
  attracts=new ArrayList<Attractor>(); 
  for(int i=0;i<100;i++){
  attracts.add(new Attractor());
}
nodes=new ArrayList<Node>();
nodes.add(new Node(new PVector(width*0.5,height-20)));
colorMode(HSB,360,100,100);
}
void draw(){
  background(200);
  for(Attractor a:attracts){
    a.display();
  }
  for(Node n:nodes){
  n.display();
  
}
for(int i=attracts.size()-1;i>=0;i--){
  Attractor a= attracts.get(i);
  if(a.update()){
  attracts.remove(i);
}
}
for(int i=nodes.size()-1;i>=0;i--){
  Node n =nodes.get(i);
  n.update();
}
}
