const units = [
 ["Be: am / is / are","Verb to be","✦","Aprende a usar el verbo be."],
 ["Possessive adjectives","My, your, his, her","⌂","Habla de pertenencias."],
 ["Have got","Have / has got","＋","Describe lo que tienes."],
 ["Plural nouns","Singular and plural","▤","Forma plurales en inglés."],
 ["Articles","A / an / the","◉","Usa los artículos correctamente."],
 ["Demonstratives","This / that / these / those","☞","Señala personas y objetos."],
 ["There is / There are","Describing places","⌂","Describe lo que hay en un lugar."],
 ["Countable nouns","Some / any","◌","Habla de cantidades."],
 ["Present simple","Daily routines","↻","Expresa hábitos y rutinas."],
 ["Adverbs of frequency","Always / usually / never","◷","Indica con qué frecuencia."],
 ["Present continuous","Actions now","▷","Describe acciones en progreso."],
 ["Present simple vs continuous","Two present forms","⇄","Distingue hábitos y acciones actuales."],
 ["Can / can't","Ability and permission","✓","Expresa habilidad y permiso."],
 ["Past simple: be","Was / were","◴","Habla de situaciones pasadas."],
 ["Past simple","Regular and irregular verbs","←","Cuenta acciones terminadas."],
 ["Future forms","Will / going to","↗","Habla del futuro."],
 ["Comparatives","Comparing things","⇧","Compara personas y objetos."],
 ["Superlatives","The biggest / the best","★","Expresa el grado máximo."],
 ["Prepositions","Time and place","⌖","Ubica acciones y objetos."],
 ["Revision","Review and progress","◎","Repasa lo aprendido."]
];
const lessonDetails = {
  0:{es:"El verbo be significa ser o estar. Cambia según el sujeto: I am, you are, he/she/it is, we are, they are.",en:"The verb be describes identity, condition or location. Its form changes with the subject.",example:"I am a student. / Yo soy estudiante.\nShe is happy. / Ella está feliz.",q:"Choose the correct sentence:",opts:["They is friends.","They are friends.","They am friends."],a:1,why:"They se combina con are: They are friends."},
  1:{es:"Los adjetivos posesivos indican a quién pertenece algo: my (mi), your (tu), his (su de él), her (su de ella), its (su de eso), our (nuestro), their (su de ellos).",en:"Possessive adjectives come before a noun and show who owns something.",example:"This is my book. / Este es mi libro.\nTheir house is big. / Su casa es grande.",q:"Complete: Anna loves ___ dog.",opts:["his","her","their"],a:1,why:"Her corresponde a Anna (she)."},
  2:{es:"Have got / has got expresa posesión. Usa have got con I, you, we, they; y has got con he, she, it.",en:"Use have got or has got to talk about possession.",example:"I have got a sister. / Tengo una hermana.\nHe has got a bike. / Él tiene una bicicleta.",q:"Choose: My brother ___ blue eyes.",opts:["have got","has got","are got"],a:1,why:"My brother = he, por eso usamos has got."}
};
let completed = JSON.parse(localStorage.getItem("gwa_completed")||"[]");
let tab = "register";
const $ = s => document.querySelector(s);
function renderUnits(){ $("#unitGrid").innerHTML=units.map((u,i)=>'<button class="unit-card" data-unit="'+i+'"><div class="unit-top"><span>UNIT '+String(i+1).padStart(2,"0")+'</span><span class="unit-icon">'+(completed.includes(i)?"✓":u[2])+'</span></div><div><h3>'+u[0]+'</h3><p>'+u[3]+'</p></div><span class="unit-link">'+(completed.includes(i)?"COMPLETED · REVIEW":"START LESSON →")+'</span></button>').join(""); const n=Math.round(completed.length/units.length*100);$("#progressText").textContent=n+"% completado";$("#progressBar").style.width=n+"%";}
function openLesson(i){const u=units[i],d=lessonDetails[i]||{es:"En esta unidad estudiarás "+u[1]+". Esta es una introducción de muestra. El contenido detallado se desarrollará siguiendo el temario confirmado del curso.",en:"In this unit, you will study "+u[1]+". This is a sample introduction. Full lesson content will follow the confirmed course syllabus.",example:"Study the rule. / Estudia la regla.",q:"¿Has revisado esta introducción?",opts:["Sí, continuar","Volver a leer"],a:0,why:"¡Muy bien! Sigue practicando paso a paso."};$("#lessonEyebrow").textContent="UNIT "+String(i+1).padStart(2,"0");$("#lessonTitle").textContent=u[0];$("#lessonContent").innerHTML='<div class="lesson-copy"><h3>Explicación en español</h3><p>'+d.es+'</p><h3>Explanation in English</h3><p>'+d.en+'</p><div class="example"><b>Examples / Ejemplos</b><br>'+d.example.replaceAll("\n","<br>")+'</div><h3>Quick practice / Práctica</h3><p>'+d.q+'</p><div id="quizOptions">'+d.opts.map((o,j)=>'<button class="quiz-option" data-answer="'+j+'">'+o+'</button>').join("")+'</div><p id="quizFeedback" class="form-hint"></p></div>';$("#lessonContent").dataset.unit=i;$("#lessonContent").dataset.answer=d.a;$("#lessonContent").dataset.why=d.why;$("#lessonDialog").showModal();}
$("#unitGrid").addEventListener("click",e=>{const b=e.target.closest("[data-unit]");if(b)openLesson(Number(b.dataset.unit));});
$("#lessonContent").addEventListener("click",e=>{const b=e.target.closest("[data-answer]");if(!b)return;const correct=Number(b.dataset.answer)===Number($("#lessonContent").dataset.answer);$("#lessonContent").querySelectorAll(".quiz-option").forEach(x=>{x.disabled=true;if(Number(x.dataset.answer)===Number($("#lessonContent").dataset.answer))x.classList.add("correct");});if(!correct)b.classList.add("wrong");$("#quizFeedback").textContent=correct?"¡Correcto! / Correct! "+$("#lessonContent").dataset.why:"Inténtalo de nuevo en la próxima revisión. / Review the explanation. "+$("#lessonContent").dataset.why;if(correct){const i=Number($("#lessonContent").dataset.unit);if(!completed.includes(i)){completed.push(i);localStorage.setItem("gwa_completed",JSON.stringify(completed));renderUnits();}}});
function toast(t){const el=$("#toast");el.textContent=t;el.classList.add("show");setTimeout(()=>el.classList.remove("show"),2600);}
$("#startLearning").onclick=()=>$("#course").scrollIntoView({behavior:"smooth"});
$("#loginOpen").onclick=()=>$("#authDialog").showModal();
document.querySelectorAll("[data-close]").forEach(b=>b.onclick=()=>$("#"+b.dataset.close).close());
document.querySelectorAll("[data-tab]").forEach(b=>b.onclick=()=>{tab=b.dataset.tab;document.querySelectorAll(".tab").forEach(x=>x.classList.toggle("active",x===b));$("#authForm").querySelector('[name="name"]').parentElement.style.display=tab==="register"?"block":"none";$("#authSubmit").textContent=tab==="register"?"Solicitar acceso":"Entrar";$("#authHint").textContent=tab==="register"?"El administrador debe aprobar tu solicitud antes de entrar.":"Esta demostración no crea sesiones seguras.";});
$("#authForm").onsubmit=e=>{e.preventDefault();const f=new FormData(e.target),name=f.get("name"),email=f.get("email");if(tab==="register"){const req=JSON.parse(localStorage.getItem("gwa_requests")||"[]");req.push({name,email,status:"pending"});localStorage.setItem("gwa_requests",JSON.stringify(req));toast("Solicitud guardada en esta demostración.");}else toast("El inicio de sesión estará disponible al configurar autenticación segura.");$("#authDialog").close();e.target.reset();};
function renderAdmin(){const req=JSON.parse(localStorage.getItem("gwa_requests")||"[]");$("#adminRequests").innerHTML=req.length?req.map((r,i)=>'<div class="request-row"><span><b>'+r.name+'</b><br>'+r.email+' · '+r.status+'</span>'+(r.status==="pending"?'<button data-approve="'+i+'">Aprobar</button>':'✓')+'</div>').join(""):"<p class='form-hint'>No hay solicitudes en este navegador.</p>";}
document.addEventListener("keydown",e=>{if(e.altKey&&e.shiftKey&&e.key.toLowerCase()==="a"){renderAdmin();$("#adminDialog").showModal();}});
$("#adminRequests").onclick=e=>{const b=e.target.closest("[data-approve]");if(!b)return;const req=JSON.parse(localStorage.getItem("gwa_requests")||"[]");req[Number(b.dataset.approve)].status="approved";localStorage.setItem("gwa_requests",JSON.stringify(req));renderAdmin();};
renderUnits();