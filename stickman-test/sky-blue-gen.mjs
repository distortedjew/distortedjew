import fs from 'node:fs';
const p = JSON.parse(fs.readFileSync('proj/project.json','utf8'));
const END=17.6065, T=[0,1.66,4.73,11.74,14.44,END];
const g='#e7e9eb', m='#858990';
p.captions=[[0.1,1.38,'Why is the sky blue?'],[1.7,2.95,'Sunlight looks white,'],[3.0,4.45,'but it hides every color.'],[4.75,5.7,'When it hits the air,'],[5.9,7.5,'tiny molecules scatter'],[7.5,8.8,'blue light the most.'],[8.9,10.4,'Blue bounces everywhere,'],[10.4,11.7,'and fills the sky.'],[12.1,13.1,'At sunset, light'],[13.1,14.2,'travels farther.'],[14.5,16.0,'The blue scatters away,'],[16.0,17.5,'red and orange remain.']].map(([start,end,text])=>({start,end,text}));
let n=0; const id=()=>'l'+(n++);
const pulse=d=>{const k=[];for(let t=0;t<d-0.1;t+=0.8)k.push({t:+t.toFixed(2),scaleX:1+0.07*((t/0.8|0)%2),scaleY:1+0.07*((t/0.8|0)%2)});return k;};
const sun=(x,y,r,keys)=>({id:id(),type:'group',x,y,keys,children:[{id:id(),type:'ellipse',x:-r*1.4,y:-r*1.4,w:r*2.8,h:r*2.8,fill:'#3a3d42'},{id:id(),type:'ellipse',x:-r,y:-r,w:r*2,h:r*2,fill:g}]});
const dots=(cnt,x0,y0,w,h,seed,t0,t1,fill)=>{let s=seed;const rnd=()=>(s=(s*16807)%2147483647)/2147483647;const out=[];
 for(let i=0;i<cnt;i++){const x=x0+rnd()*w,y=y0+rnd()*h,r=7+rnd()*7;const cl=(v,a,b)=>Math.max(a,Math.min(b,v));const wob=()=>(rnd()-.5)*160;
  out.push({id:id(),type:'ellipse',x:0,y:0,w:r*2,h:r*2,fill,keys:[{t:t0,x,y,alpha:0},{t:t0+.4,x,y,alpha:1},{t:(t0+t1)/2,x:cl(x+wob(),x0,x0+w),y:cl(y+wob(),y0,y0+h),alpha:1},{t:t1,x:cl(x+wob(),x0,x0+w),y:cl(y+wob(),y0,y0+h),alpha:fill===g?1:.6}]});}
 return out;};
const bg=()=>({id:id(),type:'rect',x:0,y:0,w:1280,h:2276,fill:'#0d0e10'});
const mk=(i,intent,layers,bgs)=>{const ids=layers.filter(l=>!bgs.includes(l)).map(l=>l.id);
 return {id:'shot-'+i,start:T[i],end:T[i+1],layers,portrait:{intent,background_ids:bgs.map(l=>l.id),regions:[{id:'stage-'+i,role:'actor',intent:'main story action stays centred in the phone safe stage',layer_ids:ids,region:{x:80,y:190,w:1030,h:1480}}]}};};
const shots=[];
{const b=bg();shots.push(mk(0,'Title stacked in upper third, sun rising centre; action sits above caption band',[b,{id:id(),type:'text',text:'WHY IS THE',x:140,y:380,size:110,bold:true},{id:id(),type:'text',text:'SKY BLUE?',x:140,y:520,size:150,bold:true,keys:[{t:0,alpha:0},{t:.4,alpha:1}]},sun(640,1100,130,[{t:0,scaleX:.4,scaleY:.4,alpha:0},{t:.8,scaleX:1,scaleY:1,alpha:1},{t:1.5,scaleX:1.08,scaleY:1.08,alpha:1}])],[b]));}
{const b=bg();shots.push(mk(1,'Vertical beam from sun through prism fans into gray rays',[b,sun(640,340,90,pulse(3.0)),{id:id(),type:'text',text:'WHITE LIGHT',x:310,y:520,size:80,bold:true},{id:id(),type:'line',points:[[640,450],[640,900]],stroke:g,lineWidth:18,progress:1,keys:[{t:0,progress:0},{t:1,progress:1}]},{id:id(),type:'path',commands:[['M',560,900],['L',720,900],['L',640,1020],['Z']],fill:'none',stroke:g,lineWidth:6},
 ...[['#e7e9eb',320],['#c4c7cc',460],['#a2a6ad',640],['#858990',820],['#5f6368',960]].map(([c,x],i)=>({id:id(),type:'line',points:[[640,1010],[x,1560]],stroke:c,lineWidth:10,progress:1,keys:[{t:1.2+i*.12,progress:0},{t:1.8+i*.12,progress:1}]})),
 {id:id(),type:'text',text:'EVERY COLOR INSIDE',x:150,y:1580,size:70,bold:true,keys:[{t:1.6,alpha:0},{t:2.2,alpha:1}]}],[b]));}
{const b=bg(),air=bg();air.type='rect';Object.assign(air,{x:90,y:480,w:1020,h:1170,radius:40,fill:'#17191c',stroke:m});shots.push(mk(2,'Air box fills the stage; bright blue dots scatter in every direction',[b,air,sun(640,320,70,pulse(6.9)),{id:id(),type:'text',text:'AIR',x:540,y:540,size:90,bold:true},...dots(14,140,680,900,900,12345,.2,6.9,m),...dots(22,140,680,900,900,987,.8,6.9,g)],[b,air]));}
{const b=bg(),gr=bg();Object.assign(gr,{y:1300,h:900,fill:'#17191c'});shots.push(mk(3,'Low sun on the horizon sends a long beam across the screen',[b,gr,sun(310,1300,120,[{t:0,y:900},{t:2.6,y:1300}]),{id:id(),type:'line',points:[[310,1300],[1090,1300]],stroke:g,lineWidth:16,progress:1,keys:[{t:.3,progress:0},{t:1.6,progress:1}]},{id:id(),type:'text',text:'LONGER PATH',x:420,y:1180,size:80,bold:true,keys:[{t:.8,alpha:0},{t:1.4,alpha:1}]},...dots(10,450,1250,600,40,55,.5,2.6,m)],[b,gr]));}
{const b=bg(),gr=bg();Object.assign(gr,{y:1300,h:900,fill:'#17191c'});shots.push(mk(4,'Blue label fades, red and orange label appears over the setting sun',[b,gr,sun(640,1300,150,pulse(3.1)),{id:id(),type:'text',text:'BLUE: GONE',x:230,y:560,size:120,bold:true,keys:[{t:0,alpha:1},{t:1,alpha:.15}]},{id:id(),type:'text',text:'RED + ORANGE',x:160,y:820,size:120,bold:true,keys:[{t:.8,alpha:0},{t:1.6,alpha:1}]}],[b,gr]));}
const why={group:['actor','The sun pulses as its light is described'],ellipse:['prop','Light particles scatter through the air to show scattering'],line:['prop','The light beam draws across to show its path']};
for(const sh of shots)for(const l of sh.layers)if(l.keys&&why[l.type]&&l.type!=='text'){const [role,reason]=why[l.type];l.motion={role,reason};}
p.shots=shots;
p.sfx=[{time:.1,kind:'pop',gain:.03},{time:1.7,kind:'chime',gain:.025},{time:4.75,kind:'pop',gain:.03},{time:12.1,kind:'paper',gain:.03},{time:16,kind:'jingle',gain:.02}];
p.ambience=[{path:'ambience.wav',start:0,end:END,gain:.05}];
p.reference_review.author_id='claude-session';
p.reference_review.capability={mode:'disclosed_limited',environment:'cloud container; accepted reference media (assets/) not installed',limitations:['assets/ reference films unavailable','no independent reviewer']};
fs.writeFileSync('proj/project.json',JSON.stringify(p,null,2));
