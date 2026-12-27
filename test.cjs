// Run with Node.js from the repository root. Canvas and iOS hardware are stubbed.
const fs=require('node:fs'),assert=require('node:assert/strict')
const ctx=new Proxy({},{get:()=>()=>({addColorStop(){}})})
const element=()=>({style:{},parentElement:{firstChild:{},lastChild:{}},hidden:true,getContext:()=>ctx,append(child){this.firstChild??=child},replaceChildren(){}})
const elements={},document={createElement:element,getElementById:id=>elements[id]??=element(),querySelector:element,querySelectorAll:()=>[],addEventListener(){}}
const window={},innerWidth=844,innerHeight=390,matchMedia=()=>({matches:true}),requestAnimationFrame=()=>{},localStorage={}
eval(fs.readFileSync('App/index.html','utf8').split('<script>')[1].split('</script>')[0]+ `
draw();panel();$('closePanel').onclick()
for(let index=0;index<3;index++){
 profile.track=index;selectRace();start();assert.equal(d,0);pause();assert.equal(mode,'paused');start()
 keys.w=true
 for(let i=0;i<12000&&mode==='run';i++){
  keys.d=x<-.04;keys.a=x>.04;keys[' ']=t>1&&t%15<3;update(1/60)
  if(i%500===0)draw()
 }
 assert.equal(mode,'done');assert.equal(profile.records[index].length,1);console.log(courses[index],fmt(t),place)
}
assert.equal(JSON.parse(localStorage.rushV2).credits,profile.credits)
start();keys.w=true;update(.05);assert(v>0);keys.s=true;update(.05);assert.equal(v,0)
assert.equal(profile.credits,500); grid();duel();let bank=profile.credits;for(let j=1;j<=2;j++){assert.equal(player,j);if(j===2)start();keys.w=true;for(let i=0;i<10000&&mode==="run";i++){keys.d=x<-.04;keys.a=x>.04;keys[" "]=j===2&&t>1&&t%15<3;update(1/60);if(i%100===0)draw()}assert.equal(mode,"done");assert(ghost.length>500)}assert(duelOver);assert.equal(profile.credits,bank);console.log($("msg").textContent);start();assert.equal(player,1);assert.equal(ghost.length,0);grid();assert.equal(player,0)
console.log('Passed')
`)
