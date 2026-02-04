class Attractor{
  PVector pt;
   Attractor(){ 
   pt=new PVector(random(width),random(height));
}
  boolean update (){
    //find close node
    Node n=null;
    float closest=MAX_FLOAT;
    for(Node n1:nodes){
    float d =PVector.dist(pt,n1.pt);
    if(d<kill){
      return true;
    }
    if(d<range&&d<closest){
      n=n1;
      closest=d;
    }
    }
    if(n!=null){
      n.targets.add(pt);
      
    }
    return false;
  }
  void display(){
    fill(0,100,100);
circle(pt.x,pt.y,5);
}
}
