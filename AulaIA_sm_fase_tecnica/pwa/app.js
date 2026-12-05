const screens = [...document.querySelectorAll(".screen")];
function go(id){
  screens.forEach(s=>s.classList.toggle("active",s.id===id));
  document.querySelectorAll(".nav-item").forEach(b=>b.classList.toggle("active",b.dataset.go===id));
  window.scrollTo({top:0,behavior:"smooth"});
}
document.querySelectorAll("[data-go]").forEach(b=>b.addEventListener("click",()=>go(b.dataset.go)));
const subjects=["Matemáticas","Lengua Castellana y Literatura","Inglés / Lengua Extranjera","Biología y Geología","Física y Química","Geografía e Historia","Tecnología y Digitalización","Educación Física","Educación Plástica, Visual y Audiovisual","Música","Optativas del centro"];
document.getElementById("subjectList").innerHTML=subjects.map((s,i)=>`<label class="subject-row"><input type="checkbox" ${i<7?"checked":""}><span><b>${s}</b><small>${i<7?"Materia de referencia":"Confirmar si la cursa"}</small></span></label>`).join("");
const voice=document.getElementById("voice");
voice.value=localStorage.getItem("aulaia_voice")||"marin";
voice.addEventListener("change",()=>localStorage.setItem("aulaia_voice",voice.value));
function addBubble(text,kind){
  const node=document.createElement("div");node.className="bubble "+kind;node.textContent=text;
  document.getElementById("messages").appendChild(node);node.scrollIntoView({block:"nearest"});
}
document.getElementById("sendBtn").addEventListener("click",send);
document.getElementById("messageInput").addEventListener("keydown",e=>{if(e.key==="Enter")send()});
function send(){
  const input=document.getElementById("messageInput");const value=input.value.trim();if(!value)return;
  addBubble(value,"student");input.value="";
  setTimeout(()=>addBubble("Esta es una demostración visual. Cuando conectemos el motor de IA, analizaré tu pregunta, tus apuntes y tu progreso para explicártelo paso a paso.","teacher"),350);
}
document.getElementById("micBtn").addEventListener("click",()=>document.getElementById("micStatus").textContent="La conversación por voz se activará al integrar la sesión segura de voz. Esta demo no accede al micrófono.");
function listFiles(fileList){
 const target=document.getElementById("fileList");
 if(!fileList.length)return;
 if(target.querySelector(".muted"))target.innerHTML="";
 [...fileList].forEach(file=>{
   const row=document.createElement("div");row.className="file-entry";
   const icon=document.createElement("span");icon.textContent=file.type.includes("image")?"▧":file.type==="application/pdf"?"▤":"▣";
   const name=document.createElement("b");name.textContent=file.name;
   const size=document.createElement("small");size.textContent=" · "+Math.max(1,Math.round(file.size/1024))+" KB · solo local";
   row.append(icon,name,size);target.appendChild(row);
 });
}
document.getElementById("fileInput").addEventListener("change",e=>listFiles(e.target.files));
document.getElementById("cameraInput").addEventListener("change",e=>listFiles(e.target.files));
if("serviceWorker" in navigator && location.protocol.startsWith("http")) navigator.serviceWorker.register("./sw.js").catch(()=>{});
