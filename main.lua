pcall(require,"import")
local ctx=activity or service or this
local bind=luajava.bindClass
local AlertDialog=bind("android.app.AlertDialog")
local ArrayAdapter=bind("android.widget.ArrayAdapter")
local ListView=bind("android.widget.ListView")
local EditText=bind("android.widget.EditText")
local Toast=bind("android.widget.Toast")
local Intent=bind("android.content.Intent")
local Uri=bind("android.net.Uri")
local Context=bind("android.content.Context")
local ClipData=bind("android.content.ClipData")
local File=bind("java.io.File")
local RArray=bind("java.lang.reflect.Array")
local B64=bind("android.util.Base64")
local LAYOUT=bind("android.R$layout").simple_list_item_1
local APP_NAME="Gemini Text to Audio Studio"
local APP_VERSION="1.2"
local DEV_NAME="Hafiz Ahmed Madni"
local DEV_PHONE="+92 341 2437851"
local DEV_WA="923412437851"
local DEV_EMAIL="ilovemuhammadsaw699@gmail.com"
local BASE="https://generativelanguage.googleapis.com/v1beta"
local MAX_PER_GROUP=10
local CHUNK_AUDIO=1000
local CHUNK_SCRIPT=4500
local VOICES={
{"Zephyr","female","bright"},{"Puck","male","upbeat"},{"Charon","male","informative"},
{"Kore","female","firm"},{"Fenrir","male","excitable"},{"Leda","female","youthful"},
{"Orus","male","firm"},{"Aoede","female","breezy"},{"Callirrhoe","female","easy-going"},
{"Autonoe","female","bright"},{"Enceladus","male","breathy"},{"Iapetus","male","clear"},
{"Umbriel","male","easy-going"},{"Algieba","male","smooth"},{"Despina","female","smooth"},
{"Erinome","female","clear"},{"Algenib","male","gravelly"},{"Rasalgethi","male","informative"},
{"Laomedeia","female","upbeat"},{"Achernar","female","soft"},{"Alnilam","male","firm"},
{"Schedar","male","even"},{"Gacrux","female","mature"},{"Pulcherrima","female","forward"},
{"Achird","male","friendly"},{"Zubenelgenubi","male","casual"},{"Vindemiatrix","female","gentle"},
{"Sadachbia","male","lively"},{"Sadaltager","male","knowledgeable"},{"Sulafat","female","warm"},
}
local STYLES={
{"Storyteller","a warm, expressive storyteller with natural dramatic pauses"},
{"Sad and emotional","soft, slow and sorrowful, with a trembling emotional tone"},
{"Happy","bright, joyful and smiling"},
{"Cheerful and friendly","cheerful, friendly and welcoming"},
{"Calm and relaxing","calm, soothing and unhurried"},
{"Excited and energetic","excited, fast and full of energy"},
{"Dramatic and suspenseful","dramatic and suspenseful, building tension"},
{"Mysterious whisper","a hushed, mysterious whisper"},
{"Bedtime story","gentle, sleepy and soothing, like a bedtime story"},
{"News anchor","clear, professional and neutral like a newsreader"},
{"Documentary narrator","deep, authoritative and thoughtful like a documentary narrator"},
{"Motivational speaker","powerful, inspiring and confident"},
{"Funny and playful","funny, playful and lighthearted"},
{"Serious and authoritative","serious, firm and authoritative"},
{"Romantic and gentle","gentle, warm and romantic"},
{"Teacher explaining","patient, clear and encouraging like a good teacher"},
{"Islamic lecture (bayan)","calm, respectful and heartfelt, like a scholar giving a bayan"},
{"Poetic and lyrical","soft, rhythmic and poetic, with graceful pauses"},
{"Horror and scary","slow, eerie and chilling, with fearful pauses"},
{"Heroic and epic","grand, heroic and epic, like a legend being told"},
{"Kids story","playful, animated and simple, like telling a story to young children"},
{"Crime and thriller","tense, fast and gripping, like a crime thriller"},
{"Comforting and hopeful","kind, reassuring and full of hope"},
{"Sports commentator","fast, loud and thrilling, like a live sports commentator"},
{"Radio host","warm, smooth and engaging, like a radio host"},
{"Audiobook narrator","natural, clear and steady, like a professional audiobook narrator"},
{"Angry and intense","intense, sharp and forceful"},
{"Spiritual and peaceful","peaceful, humble and deeply calm"},
{"Default / Normal","natural and neutral"},
{"Funny jokes / Comedy","funny, full of jokes, with comic timing"},
{"Islamic: Tilawat (Sudais/Shuraim, fixed pace)","a slow, steady, melodious Quran recitation (tilawat) at a fixed pace, in the style of Sheikh Sudais and Sheikh Shuraim, with correct tajweed pauses"},
{"Islamic: Hadees (Arabic + Tarjuma)","a clear, respectful reading of a hadith, first the Arabic text slowly, then the translation (tarjuma) in a calm voice"},
{"Islamic: Dua (humble and crying)","humble, soft and tearful, like a heartfelt dua with emotion and sincerity"},
{"Islamic: Naat / Kalam (melodic)","melodic, gentle and loving, like reciting a naat or kalam with rhythm"},
{"Islamic: Waqia / Story (deep and serious)","deep, serious and respectful, like narrating an Islamic waqia"},
{"Dynamic human (auto emotion: laugh and cry)","like a real human with automatic emotion, naturally laughing, crying, sighing and changing tone with the meaning of each sentence"},
{"Cartoon: thin and squeaky (patli aawaz)","a thin, high-pitched, squeaky cartoon voice"},
{"Cartoon: thick and goofy (moti aawaz)","a thick, deep, goofy cartoon voice"},
{"Sarcastic / Irony (tanzia)","sarcastic and ironic, with a teasing tone"},
{"Natural","natural, relaxed and human"},
{"Warm and friendly","warm, friendly and kind"},
{"Religious and respectful","calm, humble, religious and respectful"},
{"Advertisement","catchy, persuasive and upbeat like a radio advertisement"},
{"Customer support","polite, patient and helpful like a customer support agent"},
{"Meditation and relaxing","very slow, soft and deeply relaxing, guiding meditation"},
{"Breaking news","urgent, sharp and serious like a breaking news alert"},
{"Movie trailer","deep, dramatic and powerful like a movie trailer voice-over"},
{"Mystery / Detective","low, suspicious and curious, like a detective story"},
{"Wise elder","slow, wise, gentle and experienced, like an elder giving advice"},
{"Shy and nervous","shy, hesitant and a little nervous"},
{"Public speech","loud, confident and clear, like a speech to a crowd"},
{"Game show host","loud, cheerful and exciting, like a game show host"},
{"Casual chat","casual, relaxed and conversational"},
{"Presentation","clear, organized and professional, like a business presentation"},
{"Custom (write your own)","__custom__"},
}
local PSTYLES={
{"Casual conversation","a relaxed, friendly conversation between friends"},
{"Friendly interview","a friendly interview where hosts ask questions and guests explain"},
{"Educational explainer","an educational discussion that explains ideas clearly with examples"},
{"Funny banter","a funny conversation full of light jokes and playful banter"},
{"Debate and discussion","a respectful debate with different viewpoints"},
{"Storytelling podcast","an emotional storytelling podcast where speakers narrate and react"},
{"News discussion","a professional news discussion with analysis"},
{"Motivational talk show","an energetic, inspiring talk show"},
{"Islamic knowledge discussion","a respectful, thoughtful discussion about faith and knowledge"},
{"Comedy talk show","a comedy talk show with quick jokes, teasing and laughter"},
{"Sports talk show","an energetic sports talk show with analysis, opinions and excitement"},
{"True crime podcast","a serious, suspenseful true crime podcast"},
{"Kids and family show","a cheerful, simple and safe show for children and families"},
{"Technology and business","a smart discussion about technology and business with practical insights"},
{"Heartfelt and emotional talk","a deep, sincere and emotional conversation"},
{"Radio show","a lively radio show with a friendly host and fun interaction"},
}
local LANGS={
{"Same language as my text","the same language as the user's material"},
{"Urdu","Urdu, written in Urdu script"},
{"English","English"},
{"Hindi","Hindi, written in Devanagari script"},
{"Arabic","Arabic"},
{"Roman Urdu (Urdu written in English letters)","Roman Urdu, Urdu written in English (Latin) letters"},
{"Bengali","Bengali, written in Bengali script"},
{"Nepali","Nepali, written in Devanagari script"},
{"Punjabi","Punjabi, written in Shahmukhi script"},
{"Pashto","Pashto"},
{"Sindhi","Sindhi"},
{"Persian / Farsi","Persian (Farsi)"},
{"Chinese / Mandarin","Mandarin Chinese"},
{"Tamil","Tamil"},
{"Telugu","Telugu"},
{"Marathi","Marathi"},
{"Gujarati","Gujarati"},
{"Malayalam","Malayalam"},
{"Turkish","Turkish"},
{"Spanish","Spanish"},
{"French","French"},
}
local cfg
local function styleText()
local t=STYLES[cfg.style][2]
if t=="__custom__"then
t=(cfg.customStyle and cfg.customStyle~="")and cfg.customStyle or"natural and clear"
end
return t
end
local GREETS={
{"Islamic greeting (Assalam o Alaikum wa Rahmatullahi wa Barakatuh)",
'start with the Islamic greeting "Assalam o Alaikum wa Rahmatullahi wa Barakatuh" (written as السلام علیکم ورحمۃ اللہ وبرکاتہ when the language is Urdu or Arabic); at the very end say a polite thank you and "Allah Hafiz" (written as اللہ حافظ when the language is Urdu)'},
{"English welcome",
'start with a warm, professional welcome such as "Hello and welcome"; at the very end thank the listener and say goodbye'},
{"No greeting",nil},
{"My own opening line",nil},
{"Islamic greeting + subscribe and bell icon request",
'start with the Islamic greeting "Assalam o Alaikum wa Rahmatullahi wa Barakatuh" (written as السلام علیکم ورحمۃ اللہ وبرکاتہ when the language is Urdu or Arabic), then add a short, polite request like a professional YouTube channel: before starting, kindly ask the audience to subscribe to the channel and press the bell icon; at the very end say a polite thank you and "Allah Hafiz"'},
{"English greeting + subscribe and bell icon request",
'start with a warm welcome, then add a short, polite request like a professional YouTube channel: before starting, kindly ask the audience to subscribe to the channel and press the bell icon; at the very end thank the audience and say goodbye'},
}
local function toast(m)Toast.makeText(ctx,tostring(m),Toast.LENGTH_LONG).show()end
local function onClick(f)
return luajava.createProxy("android.content.DialogInterface$OnClickListener",
{onClick=function(d,w)
local ok,err=pcall(f,d,w)
if not ok then toast("Error: "..tostring(err))end
end})
end
local function yield()end
local function trim(s)return(tostring(s or""):gsub("^%s+",""):gsub("%s+$",""))end
local function has(s)return s~=nil and s~=""end
local unpack_=table.unpack or unpack

-- ============================================================
-- COLORFUL DIALOG BUTTONS
-- ============================================================
local Color=bind("android.graphics.Color")
local ColorDrawable=bind("android.graphics.drawable.ColorDrawable")
local GradientDrawable=bind("android.graphics.drawable.GradientDrawable")
local TypedValue=bind("android.util.TypedValue")

local function dp(v)
local ok,r=pcall(function()
return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP,v,
ctx.getResources().getDisplayMetrics())
end)
return ok and r or v
end

local BUTTON_STYLES={
positive={bg=0xFF1E88E5,text=0xFFFFFFFF},
negative={bg=0xFFE53935,text=0xFFFFFFFF},
neutral={bg=0xFF43A047,text=0xFFFFFFFF},
}
local DIALOG_BG=0xFFFFFFFF
local TITLE_COLOR=0xFF0D47A1
local DIVIDER_COLOR=0xFFE0E0E0
local ROW_SELECTOR=0xFFE3F2FD

local function makeButtonBg(color)
local ok,g=pcall(function()
local d=GradientDrawable()
d.setShape(GradientDrawable.RECTANGLE)
d.setColor(color)
d.setCornerRadius(dp(8))
return d
end)
return ok and g or nil
end

local function styleButton(btn,kind)
if not btn then return end
local st=BUTTON_STYLES[kind]
if not st then return end
pcall(function()btn.setTextColor(st.text)end)
pcall(function()btn.setAllCaps(false)end)
pcall(function()btn.setBackground(makeButtonBg(st.bg))end)
pcall(function()btn.setPadding(dp(16),dp(10),dp(16),dp(10))end)
end

local function styleDialog(dlg)
pcall(function()
local w=dlg.getWindow()
if w then
w.setBackgroundDrawable(ColorDrawable(DIALOG_BG))
end
end)
pcall(function()styleButton(dlg.getButton(AlertDialog.BUTTON_POSITIVE),"positive")end)
pcall(function()styleButton(dlg.getButton(AlertDialog.BUTTON_NEGATIVE),"negative")end)
pcall(function()styleButton(dlg.getButton(AlertDialog.BUTTON_NEUTRAL),"neutral")end)
pcall(function()
local tv=dlg.findViewById(bind("android.R$id").title)
if tv then tv.setTextColor(TITLE_COLOR)end
end)
pcall(function()
local lv=dlg.getListView()
if lv then
lv.setDivider(ColorDrawable(DIVIDER_COLOR))
lv.setDividerHeight(1)
lv.setSelector(ColorDrawable(ROW_SELECTOR))
end
end)
end
-- ============================================================
-- END COLORFUL DIALOG BUTTONS
-- ============================================================

local function showDlg(dlg)
local isActivity=false
pcall(function()isActivity=luajava.instanceof(ctx,bind("android.app.Activity"))end)
styleDialog(dlg)
if isActivity then dlg.show()return end
local w=dlg.getWindow()
pcall(function()w.clearFlags(131072)end)
local firstErr,lastErr
for _,ty in ipairs({2032,2038,2003,2010})do
local ok,err=pcall(function()
local lp=w.getAttributes()
lp.type=ty
dlg.show()
end)
if ok then return end
firstErr=firstErr or err
lastErr=err
end
error(tostring(firstErr).." | "..tostring(lastErr))
end
local function menu(title,entries,onBack,backLabel)
local b=AlertDialog.Builder(ctx)
b.setTitle(title)
local lv=ListView(ctx)
local ad=ArrayAdapter(ctx,LAYOUT)
for _,e in ipairs(entries)do ad.add(e[1])end
lv.setAdapter(ad)
b.setView(lv)
b.setNegativeButton(backLabel or(onBack and"Back"or"Close"),
onClick(function()if onBack then onBack()end end))
local dlg=b.create()
lv.setOnItemClickListener(luajava.createProxy("android.widget.AdapterView$OnItemClickListener",{
onItemClick=function(p,v,pos,id)
dlg.dismiss()
local ok,err=pcall(entries[pos+1][2])
if not ok then toast("Error: "..tostring(err))end
end}))
showDlg(dlg)
end
local function ask(title,hint,defval,cb,onCancel)
local b=AlertDialog.Builder(ctx)
b.setTitle(title)
local et=EditText(ctx)
et.setHint(hint or"")
pcall(function()
et.setMaxLines(10)
et.setVerticalScrollBarEnabled(true)
et.setMovementMethod(bind("android.text.method.ScrollingMovementMethod").getInstance())
end)
if defval and defval~=""then et.setText(tostring(defval))end
b.setView(et)
b.setPositiveButton("OK",onClick(function()cb(tostring(et.getText().toString()))end))
b.setNegativeButton("Cancel",onClick(function()if onCancel then onCancel()end end))
showDlg(b.create())
end
local function confirm(msg,yes,no)
local b=AlertDialog.Builder(ctx)
b.setMessage(msg)
b.setPositiveButton("Yes",onClick(function()yes()end))
b.setNegativeButton("No",onClick(function()if no then no()end end))
showDlg(b.create())
end
local function share(text)
local i=Intent(Intent.ACTION_SEND)
i.setType("text/plain")
i.putExtra(Intent.EXTRA_TEXT,text)
local c=Intent.createChooser(i,"Share")
c.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
ctx.startActivity(c)
end
local function copy(text)
local cm=ctx.getSystemService(Context.CLIPBOARD_SERVICE)
cm.setPrimaryClip(ClipData.newPlainText("text",text))
toast("Copied")
end
local function showText(title,text,back)
local b=AlertDialog.Builder(ctx)
b.setTitle(title)
b.setMessage(text)
b.setPositiveButton("Share",onClick(function()share(text)if back then back()end end))
b.setNeutralButton("Copy",onClick(function()copy(text)if back then back()end end))
b.setNegativeButton("Close",onClick(function()if back then back()end end))
showDlg(b.create())
end
local function message(title,text,back)
local ok=pcall(function()
local b=AlertDialog.Builder(ctx)
b.setTitle(title)
b.setMessage(text)
b.setNegativeButton("OK",onClick(function()if back then back()end end))
showDlg(b.create())
end)
if not ok then toast(title..": "..text)end
end
local function clipText()
local ok,s=pcall(function()
local cm=ctx.getSystemService(Context.CLIPBOARD_SERVICE)
local clip=cm.getPrimaryClip()
if clip and clip.getItemCount()>0 then
return tostring(clip.getItemAt(0).coerceToText(ctx))
end
end)
if ok then return s end
end
local function sleepMs(ms)bind("java.lang.Thread").sleep(ms)end
local SAVE_FOLDERS={{"Music/Text to Voice Studio","Music"},{"Download/Text to Voice Studio","Download"},
{"Documents/Text to Voice Studio","Documents"}}
local function publicDir(name)
local p
pcall(function()
p=tostring(bind("android.os.Environment").getExternalStoragePublicDirectory(name).getAbsolutePath())
end)
return p or("/storage/emulated/0/"..name)
end
local function downloadDir()
local p
pcall(function()
local Env=bind("android.os.Environment")
p=tostring(Env.getExternalStoragePublicDirectory("Download").getAbsolutePath())
end)
return p or"/storage/emulated/0/Download"
end
local function allowFileUri()
pcall(function()
local SM=bind("android.os.StrictMode")
local VB=bind("android.os.StrictMode$VmPolicy$Builder")
SM.setVmPolicy(VB().build())
end)
end
local function scanFile(path)
pcall(function()
local arr=RArray.newInstance(bind("java.lang.Class").forName("java.lang.String"),1)
RArray.set(arr,0,path)
bind("android.media.MediaScannerConnection").scanFile(ctx,arr,nil,nil)
end)
end
local function shareFile(path)
allowFileUri()
local ok,err=pcall(function()
local i=Intent(Intent.ACTION_SEND)
i.setType(path:lower():match("%.m4a$")and"audio/mp4"or"audio/x-wav")
i.putExtra(Intent.EXTRA_STREAM,Uri.fromFile(File(path)))
local c=Intent.createChooser(i,"Share audio")
c.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
ctx.startActivity(c)
end)
if not ok then toast("Cannot share the file: "..tostring(err))end
end
local function openFile(path)
allowFileUri()
local ok,err=pcall(function()
local i=Intent(Intent.ACTION_VIEW)
i.setDataAndType(Uri.fromFile(File(path)),"audio/*")
i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
ctx.startActivity(i)
end)
if not ok then toast("Cannot open the file: "..tostring(err))end
end
local function copyToDownloads(path)
local dest
local ok,err=pcall(function()
local name=path:match("([^/]+)$")or"audio.wav"
local dir=downloadDir().."/Gemini Audio Studio"
File(dir).mkdirs()
dest=dir.."/"..name
local fin=luajava.newInstance("java.io.FileInputStream",path)
local fout=luajava.newInstance("java.io.FileOutputStream",dest)
local buf=RArray.newInstance(bind("java.lang.Byte").TYPE,65536)
local n=fin.read(buf)
while n~=nil and n>0 do
fout.write(buf,0,n)
n=fin.read(buf)
end
fout.flush()
fout.close()
fin.close()
end)
if ok then
scanFile(dest)
return dest
end
return nil,tostring(err)
end
local function ser(v,out)
local tv=type(v)
if tv=="table"then
out[#out+1]="{"
local n=#v
for i=1,n do ser(v[i],out);out[#out+1]=","end
for k,x in pairs(v)do
if not(type(k)=="number"and k>=1 and k<=n and k==math.floor(k))then
if type(k)=="string"then out[#out+1]="["..string.format("%q",k).."]="
else out[#out+1]="["..tostring(k).."]="end
ser(x,out)
out[#out+1]=","
end
end
out[#out+1]="}"
elseif tv=="string"then out[#out+1]=string.format("%q",v)
elseif tv=="number"or tv=="boolean"then out[#out+1]=tostring(v)
else out[#out+1]="nil"end
end
local function parseLua(s)
local fn
if setfenv then
fn=loadstring("return "..s)
if fn then setfenv(fn,{})end
else
fn=load("return "..s,"data","t",{})
end
if not fn then return nil end
local ok,r=pcall(fn)
if ok and type(r)=="table"then return r end
end
local DIR=tostring(ctx.getFilesDir())
local PATH=DIR.."/hm_gemini_tts.lua"
local JOBPATH=DIR.."/hm_gemini_tts_job.lua"
local CANCELPATH=DIR.."/hm_gemini_tts.cancel"
local JOBKEYS={"script","scriptSrc","scriptMode","scriptRoster","lastFile","taskStatus","taskPct"}
local function writeTable(path,t)
local out={}
ser(t,out)
local f=io.open(path,"w")
if f then f:write(table.concat(out));f:close()end
end
local function save()
local copyT={}
for k,v in pairs(cfg)do copyT[k]=v end
for _,k in ipairs(JOBKEYS)do copyT[k]=nil end
writeTable(PATH,copyT)
end
local function saveJob()
local j={}
for _,k in ipairs(JOBKEYS)do j[k]=cfg[k]end
writeTable(JOBPATH,j)
end
local function loadJob()
local f=io.open(JOBPATH,"r")
if not f then return end
local s=f:read("*a")
f:close()
local j=parseLua(s)
if j then
for _,k in ipairs(JOBKEYS)do
if j[k]~=nil then cfg[k]=j[k]end
end
end
end
local function loadCfg()
local f=io.open(PATH,"r")
if f then
local s=f:read("*a")
f:close()
cfg=parseLua(s)
end
cfg=cfg or{}
cfg.keys=cfg.keys or{"","",""}
for i=1,3 do cfg.keys[i]=cfg.keys[i]or""end
cfg.ttsModel=cfg.ttsModel or""
cfg.scriptModel=cfg.scriptModel or""
cfg.lang=cfg.lang or 1
cfg.mode=cfg.mode or"single"
cfg.voice=cfg.voice or"Kore"
cfg.style=cfg.style or 1
cfg.pstyle=cfg.pstyle or 1
cfg.greet=cfg.greet or 5
cfg.greetCustom=cfg.greetCustom or""
cfg.customStyle=cfg.customStyle or""
cfg.durationMin=cfg.durationMin or 0
cfg.parallel=cfg.parallel or 0
cfg.saveDir=cfg.saveDir or 2
cfg.fileType=cfg.fileType or 1
cfg.partPause=cfg.partPause or 1000
if cfg.announce==nil then cfg.announce=true end
cfg.musicPath=cfg.musicPath or""
cfg.musicName=cfg.musicName or""
cfg.volVoice=cfg.volVoice or 100
cfg.volSilence=cfg.volSilence or 25
cfg.volSpeak=cfg.volSpeak or 8
cfg.volIntro=cfg.volIntro or 35
cfg.introSec=cfg.introSec or 3
cfg.outroSec=cfg.outroSec or 3
if cfg.duck==nil then cfg.duck=true end
if cfg.fade==nil then cfg.fade=true end
if cfg.smartText==nil then cfg.smartText=true end
cfg.hosts=cfg.hosts or{{name="Host One",voice="Puck"}}
cfg.guests=cfg.guests or{{name="Guest One",voice="Kore"}}
cfg.text=cfg.text or""
cfg.script=cfg.script or""
cfg.scriptSrc=cfg.scriptSrc or""
cfg.scriptMode=cfg.scriptMode or""
cfg.scriptRoster=cfg.scriptRoster or""
cfg.lastFile=cfg.lastFile or""
cfg.taskStatus=cfg.taskStatus or""
loadJob()
end
local function setStatus(text,pct)
cfg.taskStatus=text or""
cfg.taskPct=pct or 0
saveJob()
end
local function setCancel()
local f=io.open(CANCELPATH,"w")
if f then f:write("1");f:close()end
end
local function clearCancel()
pcall(function()File(CANCELPATH).delete()end)
end
local function cancelRequested()
local ok,r=pcall(function()return File(CANCELPATH).exists()end)
return ok and r==true
end
local function voiceLabel(name)
for _,v in ipairs(VOICES)do
if v[1]==name then return v[1]..", "..v[2]..", "..v[3]end
end
return name
end
local function allSpeakers()
local list={}
for _,s in ipairs(cfg.hosts)do list[#list+1]=s end
for _,s in ipairs(cfg.guests)do list[#list+1]=s end
return list
end
local function rosterSig()
local n={}
for _,s in ipairs(allSpeakers())do n[#n+1]=s.name:lower()end
return table.concat(n,"|")
end
local function speakerMap()
local m={}
for _,s in ipairs(allSpeakers())do m[s.name:lower()]=s end
return m
end
local function nameTaken(name,except)
for _,s in ipairs(allSpeakers())do
if s~=except and s.name:lower()==name:lower()then return true end
end
return false
end
local function scriptValid()
if cfg.script==""then return false end
if cfg.scriptSrc~=cfg.text then return false end
if cfg.scriptMode~=cfg.mode then return false end
if cfg.mode=="podcast"and cfg.scriptRoster~=rosterSig()then return false end
return true
end
local function jstr(s)
s=tostring(s)
s=s:gsub('[%c"\\]',function(c)
if c=='"'then return'\\"'
elseif c=="\\"then return"\\\\"
elseif c=="\n"then return"\\n"
elseif c=="\r"then return"\\r"
elseif c=="\t"then return"\\t"
else return string.format("\\u%04x",c:byte())end
end)
return'"'..s..'"'
end
local function jparse(text)
local ok,j=pcall(function()return luajava.newInstance("org.json.JSONObject",text)end)
if ok then return j end
end
local function jpath(j,...)
local cur=j
for _,k in ipairs({...})do
if cur==nil then return nil end
local ok,v=pcall(function()return cur.opt(k)end)
if not ok then return nil end
cur=v
end
return cur
end
local function httpBlocking(method,url,key,body)
local u=luajava.newInstance("java.net.URL",url)
local c=u.openConnection()
c.setRequestMethod(method)
c.setConnectTimeout(30000)
c.setReadTimeout(90000)
c.setRequestProperty("x-goog-api-key",key)
if body then
c.setDoOutput(true)
c.setRequestProperty("Content-Type","application/json; charset=utf-8")
local js=luajava.newInstance("java.lang.String",body)
local bytes=js.getBytes("UTF-8")
local outs=c.getOutputStream()
outs.write(bytes)
outs.flush()
outs.close()
end
local code=c.getResponseCode()
local stream
if code<400 then stream=c.getInputStream()else stream=c.getErrorStream()end
local text=""
if stream then
local br=luajava.newInstance("java.io.BufferedReader",
luajava.newInstance("java.io.InputStreamReader",stream,"UTF-8"))
local parts={}
local line=br.readLine()
while line~=nil do
parts[#parts+1]=tostring(line)
line=br.readLine()
end
br.close()
text=table.concat(parts,"\n")
end
c.disconnect()
return code,text
end
pcall(function()
local SM=bind("android.os.StrictMode")
local TB=bind("android.os.StrictMode$ThreadPolicy$Builder")
SM.setThreadPolicy(TB().permitAll().build())
end)
local web
local webSeq=0
local function nowMs()return bind("java.lang.System").currentTimeMillis()end
local function ensureWeb()
if web then return true end
local ok=pcall(function()
web=luajava.newInstance("android.webkit.WebView",ctx)
web.getSettings().setJavaScriptEnabled(true)
web.loadDataWithBaseURL("https://generativelanguage.googleapis.com/","<html><body>x</body></html>",
"text/html","UTF-8",nil)
end)
if not ok then web=nil;return false end
local t0=nowMs()
while nowMs()-t0<6000 do
local pr=0
pcall(function()pr=web.getProgress()end)
if pr>=100 then break end
yield()
end
return true
end
local function webHttp(method,url,key,body)
local st={done=false,busy=false}
webSeq=webSeq+1
local id=tostring(webSeq)
local js="(function(){window.__q=window.__q||{};var q={d:false,r:''};window.__q['"..id.."']=q;var o={method:"..jstr(method)
..",headers:{'x-goog-api-key':"..jstr(key)..(body and",'Content-Type':'application/json'"or"").."}};"
..(body and("o.body="..jstr(body)..";")or"")
.."fetch("..jstr(url)..",o).then(function(r){return r.text().then(function(t){q.r=JSON.stringify({c:r.status,t:t});q.d=true;});})"
..".catch(function(e){q.r=JSON.stringify({c:0,t:String(e)});q.d=true;});})();"
local cbDone=luajava.createProxy("android.webkit.ValueCallback",{onReceiveValue=function(v)
st.busy=false
if tostring(v)=="true"then st.done=true end
end})
local cbRes=luajava.createProxy("android.webkit.ValueCallback",{onReceiveValue=function(v)
st.res=tostring(v)
end})
local started=pcall(function()web.evaluateJavascript(js,cbDone)end)
if not started then return nil,"WebView error"end
st.busy=false
local t0=nowMs()
while not st.done do
if cancelRequested()then return nil,"Cancelled"end
if nowMs()-t0>150000 then return nil,"Timeout, no answer from Google for 2.5 minutes"end
if not st.busy then
st.busy=true
pcall(function()web.evaluateJavascript("window.__q['"..id.."'].d",cbDone)end)
end
yield()
end
pcall(function()web.evaluateJavascript("window.__q['"..id.."'].r",cbRes)end)
local t1=nowMs()
while not st.res do
if nowMs()-t1>30000 then return nil,"No answer from the web view"end
yield()
end
pcall(function()web.evaluateJavascript("delete window.__q['"..id.."']",nil)end)
local ok,c,t=pcall(function()
local val=luajava.newInstance("org.json.JSONTokener",st.res).nextValue()
local j=luajava.newInstance("org.json.JSONObject",tostring(val))
return j.getInt("c"),tostring(j.getString("t"))
end)
if not ok then return nil,"Could not read the answer"end
return c,t
end
local function http(method,url,key,body)
yield()
local ok,c,t=pcall(httpBlocking,method,url,key,body)
if ok then return c,t end
return nil,tostring(c)
end
local function errMsg(text,code)
local j=jparse(text)
local m=j and jpath(j,"error","message")
if m then return"HTTP "..code..": "..tostring(m)end
return"HTTP "..code..": "..text:sub(1,200)
end
local function classify(code,text)
local low=text:lower()
if code==429 or low:find("resource_exhausted",1,true)or low:find("quota",1,true)then return"quota"end
if code==401 or code==403 or low:find("api key not valid",1,true)
or low:find("api_key_invalid",1,true)or low:find("permission_denied",1,true)then return"key"end
if code==404 then return"model"end
if code==400 then return"bad"end
if code>=500 then return"server"end
return"other"
end
local function activeKeys()
local list={}
for _,k in ipairs(cfg.keys)do
k=trim(k)
if k~=""then list[#list+1]=k end
end
return list
end
local cache={keyStart=1,pref={}}
local function sleepCancelable(ms)
local waited=0
while waited<ms do
if cancelRequested()then return end
sleepMs(500)
waited=waited+500
end
end
local curNote=function(m)end
local function runAttempts(attempts,parse,prefKind)
local keys=activeKeys()
if#keys==0 then return nil,"No API key is set. Open API keys and models and add at least one key."end
local prefId=cache.pref[prefKind]
local order={}
for _,a in ipairs(attempts)do if a.id==prefId then order[#order+1]=a end end
for _,a in ipairs(attempts)do if a.id~=prefId then order[#order+1]=a end end
local lastErr="Unknown error"
for round=1,4 do
local sawQuota=false
for _,a in ipairs(order)do
for step=1,#keys do
if cancelRequested()then return nil,"Cancelled"end
local ki=((cache.keyStart+step-2)%#keys)+1
local code,text=http("POST",a.url,keys[ki],a.body)
local ok=code~=nil
if not ok then
lastErr="Network error: "..tostring(text)
sleepCancelable(3000)
elseif code>=200 and code<300 then
local res,perr=parse(text)
if res then
cache.keyStart=ki
cache.pref[prefKind]=a.id
return res
end
lastErr=perr or"Empty response"
sleepCancelable(1500)
else
local kind=classify(code,text)
lastErr=errMsg(text,code)
if kind=="quota"then sawQuota=true
elseif kind=="model"or kind=="bad"then
curNote("Model "..a.id.." did not work, trying another one...")
break
elseif kind=="server"then
curNote("Google server is busy, trying again...")
sleepCancelable(3000)
end
end
end
end
if not sawQuota then break end
curNote("The free quota is full on all keys. Waiting 20 seconds, then trying again (try "..round.." of 4)...")
sleepCancelable(20000)
end
return nil,lastErr
end
local function modelScore(name)
local v=tonumber(name:match("gemini%-(%d+%.?%d*)"))or 0
local t=0
if name:find("flash",1,true)then t=name:find("lite",1,true)and 2 or 3
elseif name:find("pro",1,true)then t=1 end
local stable=(name:find("preview",1,true)or name:find("exp",1,true))and 0 or 0.5
return v*10+t+stable
end
local DEFAULT_TTS={"gemini-3.8-flash-lite-tts","gemini-3.8-flash-tts","gemini-3.1-flash-tts-preview",
"gemini-2.5-flash-preview-tts","gemini-2.5-pro-preview-tts"}
local DEFAULT_TEXT={"gemini-3.8-flash","gemini-3.7-flash","gemini-3.6-flash","gemini-3.5-flash","gemini-3.5-flash-lite",
"gemini-3.1-flash-lite","gemini-3.1-pro-preview","gemini-3-flash-preview","gemini-2.5-flash","gemini-flash-latest"}
local function ensureModels()
if cache.models then return end
local m={tts={},text={}}
for _,k in ipairs(activeKeys())do
local code,text=http("GET",BASE.."/models?pageSize=200",k,nil)
if code==200 then
local j=jparse(text)
local arr=j and jpath(j,"models")
if arr then
for i=0,arr.length()-1 do
local nm=jpath(arr,i,"name")
local methods=jpath(arr,i,"supportedGenerationMethods")
if nm then
local name=(tostring(nm):gsub("^models/",""))
local mstr=methods and tostring(methods)or"generateContent"
if mstr:find("generateContent",1,true)and name:sub(1,6)=="gemini"then
if name:find("tts",1,true)then
m.tts[#m.tts+1]=name
else
local bad=false
for _,w in ipairs({"image","live","audio","embedding","robotics","computer","vision"})do
if name:find(w,1,true)then bad=true end
end
if not bad then m.text[#m.text+1]=name end
end
end
end
end
end
break
end
end
local function byScore(x,y)return modelScore(x)>modelScore(y)end
local function merge(defaults,found)
local out,seen,foundSet={},{},{}
for _,f in ipairs(found)do foundSet[f]=true end
for _,d in ipairs(defaults)do
if(#found==0 or foundSet[d])and not seen[d]then out[#out+1]=d;seen[d]=true end
end
table.sort(found,byScore)
for _,f in ipairs(found)do
if not seen[f]then out[#out+1]=f;seen[f]=true end
end
return out
end
m.tts=merge(DEFAULT_TTS,m.tts)
m.text=merge(DEFAULT_TEXT,m.text)
cache.models=m
end
local function cleanScript(s)
s=s:gsub("%*%*",""):gsub("%*",""):gsub("`",""):gsub("\r","")
s=s:gsub("\n#+%s*","\n"):gsub("^#+%s*","")
s=s:gsub("：",":")
s=s:gsub("\n\n\n+","\n\n")
return trim(s)
end
local function parseText(text)
local j=jparse(text)
if not j then return nil,"Invalid response"end
local parts=jpath(j,"candidates",0,"content","parts")
local out={}
if parts then
for i=0,parts.length()-1 do
local t=jpath(parts,i,"text")
local th=jpath(parts,i,"thought")
if t and tostring(th)~="true"then out[#out+1]=tostring(t)end
end
end
local s=trim(table.concat(out))
if s~=""then return s end
local pf=jpath(j,"promptFeedback","blockReason")
local fr=jpath(j,"candidates",0,"finishReason")
return nil,"The AI returned no text"..(pf and(", blocked: "..tostring(pf))or"")
..(fr and(", reason: "..tostring(fr))or"")
end
local function safeCut(s,n)
local i=n
while i>0 do
local b=s:byte(i+1)
if b and b>=128 and b<192 then i=i-1 else break end
end
if i<=0 then i=n end
return i
end
local function splitSentences(para)
local p=para
p=p:gsub("؟","؟\1"):gsub("۔","۔\1"):gsub("%.%s",".\1 "):gsub("!%s","!\1 "):gsub("?%s","?\1 ")
local out={}
for piece in(p.."\1"):gmatch("([^\1]*)\1")do
if piece~=""then out[#out+1]=piece end
end
return out
end
local function chunkText(text,maxLen)
local chunks,cur={},""
local function push()
if trim(cur)~=""then chunks[#chunks+1]=trim(cur)end
cur=""
end
for para in(text.."\n"):gmatch("([^\n]*)\n")do
if#para>maxLen then
push()
local piece=""
for _,sent in ipairs(splitSentences(para))do
if#piece+#sent>maxLen and piece~=""then
chunks[#chunks+1]=trim(piece)
piece=""
end
while#sent>maxLen do
local cut=safeCut(sent,maxLen)
chunks[#chunks+1]=trim(sent:sub(1,cut))
sent=sent:sub(cut+1)
end
piece=piece..sent
end
if trim(piece)~=""then chunks[#chunks+1]=trim(piece)end
else
if#cur+#para+1>maxLen then push()end
cur=cur..para.."\n"
end
end
push()
return chunks
end
local function professionalRules(part,total,podcast)
local g=cfg.greet or 1
local rules={}
local who=podcast and"the hosts"or"the narrator"
if part==1 then
local open
if g==1 or g==2 or g==5 or g==6 then
open=GREETS[g][2]
elseif g==4 and trim(cfg.greetCustom)~=""then
open='start with exactly this opening line: "'..trim(cfg.greetCustom)..'"'
end
if open then
rules[#rules+1]="PROFESSIONAL OPENING (required even if the material has no greeting): "..who.." must "
..open:gsub("; at the very end.*$","")
..", then give a short, engaging introduction of the topic"
..(podcast and" and introduce the guests"or"")..", and only then move to the main content."
else
rules[#rules+1]="Start with a short, engaging introduction of the topic before the main content."
end
end
if part==total then
local close=""
if g==1 or g==5 then close=' End with a short summary, a polite thank you and "Allah Hafiz" (اللہ حافظ when the language is Urdu).'
elseif g==2 or g==6 then close=" End with a short summary, a thank you to the listeners and a friendly goodbye."
else close=" End with a short, natural closing."end
rules[#rules+1]="PROFESSIONAL CLOSING (required):"..close
end
return table.concat(rules,"\n")
end
local wordsPerPart
local function systemPrompt(enhance,part,total)
local lang=LANGS[cfg.lang][2]
local pinfo=""
if total>1 then
pinfo="\nThis is part "..part.." of "..total.." of a longer piece. "
..(part>1 and"Continue naturally without any greeting or introduction. "or"")
..(part<total and"Do not conclude or say goodbye yet."or"")
end
local durNote=""
if wordsPerPart then
durNote="\nLength: write about "..wordsPerPart.." words for this part. If the material is only a short topic or title, write an original, detailed, engaging and accurate script about that topic."
end
local modeNote=enhance and
"\nThe material is an existing script. Improve it: richer wording, better emotion and pacing for the style, fix mistakes, keep the meaning and the same structure and speakers, same language, similar or slightly longer length. If it lacks a professional opening or closing, add them."
or""
if cfg.mode=="single"then
return"You are an expert audio storyteller and script editor. Rewrite the user's material as a polished, professional narration script to be read aloud by one voice.\n"
.."Language: "..lang..".\nDelivery style: "..styleText()..".\n"
.."Rules: keep every important fact and idea; improve flow, rhythm and punctuation so it sounds natural when spoken; use short paragraphs separated by blank lines; write numbers and abbreviations the way they are spoken; do NOT add titles, headings, markdown, bullet points, brackets, stage directions or speaker labels; output only the narration text.\n"
..professionalRules(part,total,false)
..durNote..modeNote..pinfo
end
local hosts,guests={},{}
for _,s in ipairs(cfg.hosts)do hosts[#hosts+1]=s.name end
for _,s in ipairs(cfg.guests)do guests[#guests+1]=s.name end
return"You are an expert podcast scriptwriter. Turn the user's material into a natural, engaging, professional multi-speaker podcast conversation.\n"
.."Language: "..lang..".\nPodcast style: "..PSTYLES[cfg.pstyle][2]..".\n"
.."Hosts: "..(#hosts>0 and table.concat(hosts,", ")or"none")..".\n"
.."Guests: "..(#guests>0 and table.concat(guests,", ")or"none")..".\n"
.."Rules: use ONLY these exact speaker names; write every turn on its own line in the form Name: spoken words; all speakers must speak; hosts open the show, introduce the guests and close the show; speakers react to each other naturally with short reactions, questions and follow-ups; cover all key points of the material; do NOT use markdown, brackets, emojis, stage directions or sound effects; output only the dialogue lines.\n"
..professionalRules(part,total,true)
..durNote..modeNote..pinfo
end
local function textAttempts(sys,userText)
ensureModels()
local list={}
if trim(cfg.scriptModel)~=""then list[#list+1]=trim(cfg.scriptModel)end
for _,m in ipairs(cache.models.text)do list[#list+1]=m end
local attempts,seenT={},{}
for _,m in ipairs(list)do
if not seenT[m]and#attempts<4 then
seenT[m]=true
attempts[#attempts+1]={
id=m,
url=BASE.."/models/"..m..":generateContent",
body='{"systemInstruction":{"parts":[{"text":'..jstr(sys)..'}]},'
..'"contents":[{"role":"user","parts":[{"text":'..jstr(userText)..'}]}],'
..'"generationConfig":{"temperature":0.8}}',
}
end
end
return attempts
end
local mainHandler=luajava.newInstance("android.os.Handler",bind("android.os.Looper").getMainLooper())
local function Runnable(f)
return luajava.createProxy("java.lang.Runnable",{run=function()
local ok,err=pcall(f)
if not ok then pcall(function()toast("Error: "..tostring(err))end)end
end})
end
local mainMenu
local pendingMusic
local musicMenu
local function work(fn,done)
mainHandler.postDelayed(Runnable(function()
local res={pcall(fn)}
local ok2,err2=pcall(function()done(res[1],res[2],res[3],res[4])end)
if not ok2 then
setStatus("")
message("Error",tostring(err2),mainMenu)
end
end),200)
end
local function progress(msg)
local P={cancelled=false,text=msg,dlg=nil}
local NOTE="\n\n(Hide keeps the job working in the background. Cancel job stops it.)"
local b=AlertDialog.Builder(ctx)
b.setTitle("Working")
b.setMessage(msg..NOTE)
b.setCancelable(true)
b.setPositiveButton("Hide (keep working in background)",onClick(function()
toast("Working in the background. Open the plugin again to see the progress.")
end))
b.setNegativeButton("Cancel job",onClick(function()
P.cancelled=true
setCancel()
toast("Cancelling...")
end))
local dlg=b.create()
if pcall(showDlg,dlg)then P.dlg=dlg end
function P.isHidden()
if not P.dlg then return true end
local ok,r=pcall(function()return not P.dlg.isShowing()end)
return ok and r
end
function P.set(m)
P.text=m
if not P.dlg then return end
pcall(function()
P.dlg.setMessage(m..NOTE)
if P.dlg.isShowing()then
P.dlg.getWindow().getDecorView().announceForAccessibility(m)
end
end)
end
function P.close()
if not P.dlg then return end
local d=P.dlg
P.dlg=nil
pcall(function()d.dismiss()end)
end
return P
end
local function stopped(P)
return P.cancelled or cancelRequested()
end
local function createScript()
local enhance=scriptValid()
local source=enhance and cfg.script or cfg.text
if trim(cfg.text)==""then
message("Text is empty","Please type or paste your text first.",mainMenu);return
end
if#activeKeys()==0 then
message("API key missing","Open API keys and models and add at least one Gemini API key.",mainMenu);return
end
if cfg.mode=="podcast"and#allSpeakers()<2 then
message("Speakers missing","Podcast mode needs at least 2 speakers. Add hosts or guests first.",mainMenu);return
end
clearCancel()
local chunks=chunkText(source,CHUNK_SCRIPT)
local durMode=(not enhance)and(cfg.durationMin or 0)>0
wordsPerPart=nil
if durMode then
local words=cfg.durationMin*130
local n=math.max(1,math.ceil(words/1000))
local material=source
if#material>CHUNK_SCRIPT then material=material:sub(1,safeCut(material,CHUNK_SCRIPT))end
chunks={}
for k=1,n do chunks[k]=material end
wordsPerPart=math.ceil(words/n)
end
local total=#chunks
local verb=enhance and"Enhancing"or"Creating"
local P=progress(verb.." the script, part 1 of "..total.."...")
local results={}
local function finishWith(title,text)
setStatus("")
clearCancel()
P.close()
if P.isHidden()then toast(title..". "..text:sub(1,120))else message(title,text,mainMenu)end
end
local function step(i)
if stopped(P)then
setStatus("")
clearCancel()
P.close()
toast("Script job cancelled")
if not P.isHidden()then mainMenu()end
return
end
if i>total then
local s=cleanScript(table.concat(results,cfg.mode=="single"and"\n\n"or"\n"))
if cfg.mode=="podcast"then
local map,good=speakerMap(),0
for line in(s.."\n"):gmatch("([^\n]*)\n")do
local n=line:match("^%s*(.-)%s*:")
if n and map[n:lower()]then good=good+1 end
end
if good==0 then
finishWith("Script not ready","The AI did not follow the speaker format. Please press Create script again.")
return
end
end
cfg.script=s
cfg.scriptSrc=cfg.text
cfg.scriptMode=cfg.mode
cfg.scriptRoster=rosterSig()
cfg.taskStatus=""
saveJob()
clearCancel()
P.close()
if P.isHidden()then
toast("Your script is ready ("..#s.." characters). Open the plugin to view it.")
else
showText("Script ready ("..#s.." characters)",s,mainMenu)
end
return
end
local label=verb.." the script, part "..i.." of "..total
P.set(label.."...")
setStatus(label,math.floor((i-1)*100/total))
local userText="Material:\n"..chunks[i]
if durMode and i>1 and results[#results]then
local last=results[#results]
local from=safeCut(last,math.max(0,#last-600))
userText=userText.."\n\nThe previous part ended with:\n"..last:sub(from+1)
end
work(function()
return runAttempts(textAttempts(systemPrompt(enhance,i,total),userText),parseText,"script")
end,function(ok,res,err)
if stopped(P)then step(i+1);return end
if not ok or not res then
finishWith("Could not create script",tostring(ok and err or res))
return
end
results[#results+1]=res
step(i+1)
end)
end
step(1)
end
local function ttsAttempts(text,voice,style)
ensureModels()
local list={}
if trim(cfg.ttsModel)~=""then list[#list+1]=trim(cfg.ttsModel)end
for _,m in ipairs(cache.models.tts)do list[#list+1]=m end
local attempts,seen={},{}
local t=text
if style~=""then t="Say in the following style, "..style..": "..text end
for _,m in ipairs(list)do
if not seen[m]and#attempts<4 then
seen[m]=true
attempts[#attempts+1]={
id=m,
url=BASE.."/models/"..m..":generateContent",
body='{"contents":[{"role":"user","parts":[{"text":'..jstr(t)..'}]}],'
..'"generationConfig":{"responseModalities":["AUDIO"],'
..'"speechConfig":{"voiceConfig":{"prebuiltVoiceConfig":{"voiceName":'..jstr(voice)..'}}}}}',
}
end
end
return attempts
end
local function parseAudio(text)
local j=jparse(text)
if not j then return nil,"Invalid response"end
local parts=jpath(j,"candidates",0,"content","parts")
if parts then
for i=0,parts.length()-1 do
local d=jpath(parts,i,"inlineData","data")or jpath(parts,i,"inline_data","data")
if d then
d=tostring(d)
if#d>100 then return d end
end
end
end
local fr=jpath(j,"candidates",0,"finishReason")
local pf=jpath(j,"promptFeedback","blockReason")
return nil,"No audio returned"..(fr and(", reason: "..tostring(fr))or"")
..(pf and(", blocked: "..tostring(pf))or"")
end
local B64CHARS="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local function wavInfo(b64)
local idx={}
for i=1,64 do idx[B64CHARS:byte(i)]=i-1 end
local bytes,acc,bits={},0,0
for i=1,math.min(#b64,800)do
local v=idx[b64:byte(i)]
if v==nil then break end
acc=acc*64+v
bits=bits+6
if bits>=8 then
bits=bits-8
local b=math.floor(acc/(2^bits))
bytes[#bytes+1]=b
acc=acc-b*(2^bits)
end
end
local info={off=44,rate=24000,ch=1,size=nil}
if#bytes>=28 then
local ch=bytes[23]+bytes[24]*256
local rate=bytes[25]+bytes[26]*256+bytes[27]*65536+bytes[28]*16777216
if ch>=1 and ch<=2 and rate>=8000 and rate<=96000 then
info.ch=ch
info.rate=rate
end
end
for i=1,#bytes-3 do
if bytes[i]==100 and bytes[i+1]==97 and bytes[i+2]==116 and bytes[i+3]==97 then
info.off=i-1+8
if#bytes>=i+7 then
info.size=bytes[i+4]+bytes[i+5]*256+bytes[i+6]*65536+bytes[i+7]*16777216
end
break
end
end
return info
end
local function le(v,n)
local t={}
for i=1,n do t[i]=v%256;v=math.floor(v/256)end
return t
end
local function wavHeader(dataLen,rate,ch)
local h={}
local function add(t)for _,b in ipairs(t)do h[#h+1]=b end end
local function str(s)for i=1,#s do h[#h+1]=s:byte(i)end end
str("RIFF");add(le(36+dataLen,4));str("WAVE");str("fmt ");add(le(16,4))
add(le(1,2));add(le(ch,2));add(le(rate,4));add(le(rate*ch*2,4));add(le(ch*2,2));add(le(16,2))
str("data");add(le(dataLen,4))
return h
end
local function writeHeader(raf,dataLen,fmt)
raf.seek(0)
for _,b in ipairs(wavHeader(dataLen,fmt.rate,fmt.ch))do raf.write(b)end
end
local function openOutput()
local name="audio_"..os.date("%Y%m%d_%H%M%S")..".wav"
local dirs={publicDir(SAVE_FOLDERS[cfg.saveDir or 2][2]).."/Text to Voice Studio",downloadDir().."/GeminiAudio",DIR}
for _,d in ipairs(dirs)do
local ok,raf,path=pcall(function()
local dir=File(d)
dir.mkdirs()
local p=d.."/"..name
local r=luajava.newInstance("java.io.RandomAccessFile",p,"rw")
return r,p
end)
if ok and raf then
writeHeader(raf,0,{rate=24000,ch=1})
return raf,path
end
end
return nil,nil
end
local function writeSilence(raf,ms,fmt)
local unit=fmt.ch*2
local n=math.floor(fmt.rate*ms/1000)*unit
local ok=pcall(function()
local arr=RArray.newInstance(bind("java.lang.Byte").TYPE,n)
raf.write(arr,0,n)
end)
return ok and n or 0
end
local function writePart(raf,b64,pauseMs,fmt,first)
local bytes=B64.decode(b64,0)
local n=RArray.getLength(bytes)
local off=0
local size
if b64:sub(1,5)=="UklGR"then
local info=wavInfo(b64)
off=info.off
size=info.size
if first then fmt.rate=info.rate;fmt.ch=info.ch end
end
local avail=n-off
if size and size>0 and size<avail then avail=size end
local unit=fmt.ch*2
avail=avail-(avail%unit)
if avail<=0 then return nil,"Audio data was empty"end
raf.write(bytes,off,avail)
local total=avail
if pauseMs and pauseMs>0 then total=total+writeSilence(raf,pauseMs,fmt)end
return total
end
local function smartClean(t)
t=t:gsub("https?://%S+",""):gsub("www%.%S+","")
t=t:gsub("[\240-\244][\128-\191]+","")
t=t:gsub("\226\173\144",""):gsub("\226\156\133",""):gsub("\239\184[\128-\191]","")
t=t:gsub("[%*_#`~%^|<>]","")
t=t:gsub("([!%?%.])%1+","%1")
t=t:gsub("[ \t]+"," ")
t=t:gsub(" *\n *","\n"):gsub("\n\n\n+","\n\n")
return trim(t)
end
local function buildJobs()
local scriptText=cfg.script
if cfg.smartText then scriptText=smartClean(scriptText)end
local jobsList={}
if cfg.mode=="single"then
local style=styleText()
for _,c in ipairs(chunkText(scriptText,CHUNK_AUDIO))do
jobsList[#jobsList+1]={text=c,voice=cfg.voice,style=style,pause=cfg.partPause or 350}
end
return jobsList
end
local map=speakerMap()
local style=PSTYLES[cfg.pstyle][2].."; voice delivery: "..styleText()
local turns={}
for line in(scriptText.."\n"):gmatch("([^\n]*)\n")do
line=trim(line)
if line~=""then
local n,body=line:match("^(.-)%s*:%s*(.+)$")
local sp=n and map[trim(n):lower()]
if sp then
turns[#turns+1]={sp=sp,text=trim(body)}
elseif#turns>0 then
turns[#turns].text=turns[#turns].text.." "..line
else
local first=allSpeakers()[1]
turns[#turns+1]={sp=first,text=line}
end
end
end
local merged={}
for _,t in ipairs(turns)do
local last=merged[#merged]
if last and last.sp==t.sp and#last.text+#t.text<CHUNK_AUDIO then
last.text=last.text.." "..t.text
else
merged[#merged+1]={sp=t.sp,text=t.text}
end
end
for _,t in ipairs(merged)do
local pieces=#t.text>CHUNK_AUDIO and chunkText(t.text,CHUNK_AUDIO)or{t.text}
for k,p in ipairs(pieces)do
jobsList[#jobsList+1]={text=p,voice=t.sp.voice,style=style,
pause=(k==#pieces)and math.min(cfg.partPause or 300,1000)or 80,who=t.sp.name}
end
end
return jobsList
end
local resultMenu
local ShortT=bind("java.lang.Short").TYPE
local ByteT=bind("java.lang.Byte").TYPE
local ByteBuf=bind("java.nio.ByteBuffer")
local ByteOrder=bind("java.nio.ByteOrder")
local fastIdx=pcall(function()
local t=RArray.newInstance(ShortT,1)
t[0]=7
if t[0]~=7 then error("no")end
end)
local gets=fastIdx and function(a,i)return a[i]end or function(a,i)return RArray.getShort(a,i)end
local sets=fastIdx and function(a,i,v)a[i]=v end or function(a,i,v)RArray.setShort(a,i,v)end
local function bytesToShorts(bytes,nbytes)
local n=math.floor(nbytes/2)
local sa=RArray.newInstance(ShortT,n)
local bb=ByteBuf.wrap(bytes,0,n*2).order(ByteOrder.LITTLE_ENDIAN)
bb.asShortBuffer().get(sa)
return sa,n
end
local function shortsToBytes(sa,n)
local bb=ByteBuf.allocate(n*2).order(ByteOrder.LITTLE_ENDIAN)
bb.asShortBuffer().put(sa,0,n)
return bb.array()
end
local function storeMusic(src,isUri,name)
local dest=DIR.."/bg_music.bin"
local ok,err=pcall(function()
local fin
if isUri then fin=ctx.getContentResolver().openInputStream(Uri.parse(src))
else fin=luajava.newInstance("java.io.FileInputStream",src)end
local fout=luajava.newInstance("java.io.FileOutputStream",dest)
local buf=RArray.newInstance(ByteT,65536)
local n=fin.read(buf)
while n~=nil and n>0 do
fout.write(buf,0,n)
n=fin.read(buf)
end
fout.flush();fout.close();fin.close()
end)
if ok then
cfg.musicPath=dest
cfg.musicName=name
save()
return true
end
return false,tostring(err)
end
local function decodeMusic(src,pcmPath)
local ex=luajava.newInstance("android.media.MediaExtractor")
ex.setDataSource(src)
local track,fmt,mime
for i=0,ex.getTrackCount()-1 do
local f=ex.getTrackFormat(i)
local m=tostring(f.getString("mime"))
if m:sub(1,6)=="audio/"then track=i;fmt=f;mime=m;break end
end
if not track then error("This file has no audio")end
ex.selectTrack(track)
local MC=bind("android.media.MediaCodec")
local codec=MC.createDecoderByType(mime)
codec.configure(fmt,nil,nil,0)
codec.start()
local info=luajava.newInstance("android.media.MediaCodec$BufferInfo")
local raf=luajava.newInstance("java.io.RandomAccessFile",pcmPath,"rw")
raf.setLength(0)
local rate,ch=fmt.getInteger("sample-rate"),fmt.getInteger("channel-count")
local inDone,outDone,written=false,false,0
local maxBytes=12*60*rate*ch*2
local iter=0
while not outDone do
if cancelRequested()then break end
iter=iter+1
if iter%20==0 then yield("busy")end
if not inDone then
local ii=codec.dequeueInputBuffer(10000)
if ii>=0 then
local buf=codec.getInputBuffer(ii)
local n=ex.readSampleData(buf,0)
if n<0 or written>maxBytes then
codec.queueInputBuffer(ii,0,0,0,4)
inDone=true
else
codec.queueInputBuffer(ii,0,n,ex.getSampleTime(),0)
ex.advance()
end
end
end
local oi=codec.dequeueOutputBuffer(info,10000)
if oi>=0 then
local size=info.size
if size>0 then
local out=codec.getOutputBuffer(oi)
out.position(info.offset)
local arr=RArray.newInstance(ByteT,size)
out.get(arr,0,size)
raf.write(arr,0,size)
written=written+size
end
codec.releaseOutputBuffer(oi,false)
if math.floor(info.flags/4)%2==1 then outDone=true end
elseif oi==-2 then
local of=codec.getOutputFormat()
rate,ch=of.getInteger("sample-rate"),of.getInteger("channel-count")
end
end
raf.close()
pcall(function()codec.stop();codec.release();ex.release()end)
if written<4000 then error("Could not read the music")end
return rate,ch
end
local function mixMusicFile(voicePath)
local pcm=DIR.."/bg_music.pcm"
local mrate,mch=decodeMusic(cfg.musicPath,pcm)
if cancelRequested()then return nil,"Cancelled"end
local vin=luajava.newInstance("java.io.RandomAccessFile",voicePath,"r")
local hdr=RArray.newInstance(ByteT,44)
vin.readFully(hdr)
local function hb(i)return RArray.getByte(hdr,i)%256 end
local vch=hb(22)+hb(23)*256
local vrate=hb(24)+hb(25)*256+hb(26)*65536+hb(27)*16777216
if vch<1 or vch>2 or vrate<8000 then vch,vrate=1,24000 end
local vframes=math.floor((vin.length()-44)/(vch*2))
local intro=math.floor((cfg.introSec or 3)*vrate)
local outro=math.floor((cfg.outroSec or 3)*vrate)
local totalFrames=intro+vframes+outro
local outPath=voicePath:gsub("%.wav$","").."_music.wav"
local out=luajava.newInstance("java.io.RandomAccessFile",outPath,"rw")
out.setLength(0)
writeHeader(out,0,{rate=vrate,ch=vch})
local mraf=luajava.newInstance("java.io.RandomAccessFile",pcm,"r")
local mFrameBytes=mch*2
local step=mrate/vrate
local vSil,vSpk,vIntro=(cfg.volSilence or 25)/100,(cfg.volSpeak or 8)/100,(cfg.volIntro or 35)/100
local vg=(cfg.volVoice or 100)/100
local duck,fade=cfg.duck,cfg.fade
local fadeIn,fadeOut=vrate*2,vrate*3
local BLOCK=2400
local level=vIntro
local done=0
local function readMusic(frames)
local need=frames*mFrameBytes
local buf=RArray.newInstance(ByteT,need)
local got=0
while got<need do
local r=mraf.read(buf,got,need-got)
if r==nil or r<=0 then
mraf.seek(0)
if mraf.length()<mFrameBytes then break end
else
got=got+r
end
end
return bytesToShorts(buf,got)
end
local ok,err=true,nil
while done<totalFrames do
if cancelRequested()then ok,err=false,"Cancelled";break end
local n=math.min(BLOCK,totalFrames-done)
local vstart=math.max(done,intro)
local vend=math.min(done+n,intro+vframes)
local vn=math.max(0,vend-vstart)
local vo=vstart-done
local vs
if vn>0 then
local vb=RArray.newInstance(ByteT,vn*vch*2)
vin.readFully(vb)
vs=bytesToShorts(vb,vn*vch*2)
end
local ms,mcount=readMusic(math.ceil(n*step)+2)
local mavail=math.floor(mcount/mch)
local outS=RArray.newInstance(ShortT,n*vch)
for sub=0,math.ceil(n/480)-1 do
local a=sub*480
local b=math.min(n,a+480)
local energy,cnt=0,0
if vs then
for j=math.max(a,vo),math.min(b,vo+vn)-1 do
local v=gets(vs,(j-vo)*vch)
energy=energy+(v<0 and-v or v)
cnt=cnt+1
end
if cnt>0 then energy=energy/cnt end
end
local p0=done+a
local target
if p0<intro or p0>=intro+vframes then target=vIntro
elseif duck and energy>500 then target=vSpk
else target=vSil end
level=level+(target-level)*0.3
for j=a,b-1 do
local mi=math.floor(j*step)
if mi>=mavail then mi=mavail-1 end
local m=0
if mavail>0 then
if mch==2 then m=(gets(ms,mi*2)+gets(ms,mi*2+1))/2
else m=gets(ms,mi*mch)end
end
local g=level
if fade then
local pp=done+j
if pp<fadeIn then g=g*(pp/fadeIn)end
local rem=totalFrames-pp
if rem<fadeOut then g=g*(rem/fadeOut)end
end
m=m*g
for c=0,vch-1 do
local v=0
if vs and j>=vo and j<vo+vn then v=gets(vs,(j-vo)*vch+c)*vg end
local x=math.floor(v+m)
if x>32767 then x=32767 elseif x<-32768 then x=-32768 end
sets(outS,j*vch+c,x)
end
end
end
out.write(shortsToBytes(outS,n*vch),0,n*vch*2)
done=done+n
yield("busy")
end
local dataLen=done*vch*2
pcall(function()writeHeader(out,dataLen,{rate=vrate,ch=vch})end)
pcall(function()out.close();vin.close();mraf.close()end)
if not ok then
pcall(function()File(outPath).delete()end)
return nil,tostring(err)
end
scanFile(outPath)
return outPath
end
local function encodeM4A(wavPath)
local outPath=wavPath:gsub("%.wav$","")..".m4a"
local vin=luajava.newInstance("java.io.RandomAccessFile",wavPath,"r")
local hdr=RArray.newInstance(ByteT,44)
vin.readFully(hdr)
local function hb(i)return RArray.getByte(hdr,i)%256 end
local ch=hb(22)+hb(23)*256
local rate=hb(24)+hb(25)*256+hb(26)*65536+hb(27)*16777216
if ch<1 or ch>2 or rate<8000 then ch,rate=1,24000 end
local MC=bind("android.media.MediaCodec")
local MF=bind("android.media.MediaFormat")
local fmt=MF.createAudioFormat("audio/mp4a-latm",rate,ch)
fmt.setInteger("aac-profile",2)
fmt.setInteger("bitrate",64000)
fmt.setInteger("max-input-size",16384)
local codec=MC.createEncoderByType("audio/mp4a-latm")
codec.configure(fmt,nil,nil,1)
codec.start()
local muxer=luajava.newInstance("android.media.MediaMuxer",outPath,0)
local info=luajava.newInstance("android.media.MediaCodec$BufferInfo")
local total=vin.length()-44
local sent,track,started=0,-1,false
local inDone,outDone=false,false
local chunk=RArray.newInstance(ByteT,8192)
local ok,err=true,nil
local iter=0
do
while not outDone do
if cancelRequested()then ok,err=false,"Cancelled";break end
iter=iter+1
if iter%8==0 then yield("busy")end
if not inDone then
local ii=codec.dequeueInputBuffer(10000)
if ii>=0 then
local buf=codec.getInputBuffer(ii)
buf.clear()
local want=math.min(8192,total-sent)
local n=0
if want>0 then n=vin.read(chunk,0,want)end
local pts=math.floor(sent/(rate*ch*2)*1000000)
if n==nil or n<=0 then
codec.queueInputBuffer(ii,0,0,pts,4)
inDone=true
else
buf.put(chunk,0,n)
codec.queueInputBuffer(ii,0,n,pts,0)
sent=sent+n
end
end
end
local oi=codec.dequeueOutputBuffer(info,10000)
if oi==-2 then
track=muxer.addTrack(codec.getOutputFormat())
muxer.start()
started=true
elseif oi>=0 then
local isConfig=math.floor(info.flags/2)%2==1
if info.size>0 and started and not isConfig then
local ob=codec.getOutputBuffer(oi)
ob.position(info.offset)
ob.limit(info.offset+info.size)
muxer.writeSampleData(track,ob,info)
end
codec.releaseOutputBuffer(oi,false)
if math.floor(info.flags/4)%2==1 then outDone=true end
end
end
end
pcall(function()vin.close()end)
pcall(function()codec.stop();codec.release()end)
pcall(function()if started then muxer.stop()end;muxer.release()end)
if not ok then
pcall(function()File(outPath).delete()end)
return nil,tostring(err)
end
scanFile(outPath)
return outPath
end
local function addMusicTo(path)
if not has(cfg.musicPath)then
message("No music selected","Choose background music first from the main menu.",function()resultMenu(path)end)
return
end
clearCancel()
local P=progress("Adding background music...")
setStatus("Adding background music")
work(function()return mixMusicFile(path)end,function(ok,res,err)
setStatus("")
clearCancel()
P.close()
if ok and res then
cfg.lastFile=res
saveJob()
resultMenu(res,"Background music added")
else
message("Music could not be added",tostring(ok and err or res),function()resultMenu(path)end)
end
end)
end
local player
local function stopAudio()
if player then
pcall(function()player.stop()end)
pcall(function()player.release()end)
player=nil
end
end
local function playAudio(path)
stopAudio()
local ok,err=pcall(function()
player=luajava.newInstance("android.media.MediaPlayer")
player.setDataSource(path)
player.prepare()
player.start()
end)
if not ok then toast("Cannot play: "..tostring(err))end
end
function resultMenu(path,note)
local function again()resultMenu(path,note)end
menu("Audio ready",{
{"Play audio",function()playAudio(path);again()end},
{"Stop playback",function()stopAudio();again()end},
{"Download: save a copy in the Download folder",function()
local dest,err=copyToDownloads(path)
if dest then
message("Downloaded","The audio was saved in your Download folder:\n"..dest,again)
else
message("Could not download",tostring(err).."\n\nCheck storage permission for GShow.",again)
end
end},
{"Add the background music to this audio"..(has(cfg.musicName)and(": "..cfg.musicName)or""),function()addMusicTo(path)end},
{"Share the audio file (the plugin closes and the share window opens)",function()stopAudio();shareFile(path)end},
{"Open the audio in another app",function()stopAudio();openFile(path)end},
{"File location: "..path..". Tap to copy the path",function()copy(path);again()end},
},mainMenu,"Main menu")
if note and note~=""then toast(note)end
end
local function generateAudio()
if not scriptValid()then
message("Create script first / اسکرپٹ پہلے بنائیں",
"Please create the script first. Audio is generated only from a created script.\n\nاسکرپٹ پہلے بنائیں، پھر آڈیو بنائیں۔\n\n(If you changed the text, mode or speakers after creating the script, create the script again.)",
mainMenu)
return
end
if#activeKeys()==0 then
message("API key missing","Open API keys and models and add at least one Gemini API key.",mainMenu);return
end
if cfg.mode=="podcast"and#allSpeakers()<2 then
message("Speakers missing","Podcast mode needs at least 2 speakers.",mainMenu);return
end
local jobsList=buildJobs()
if#jobsList==0 then message("Nothing to read","The script is empty.",mainMenu);return end
local raf,path=openOutput()
if not raf then
message("Cannot save file","The app could not create the audio file. Check storage permission for GShow.",mainMenu);return
end
clearCancel()
local total=#jobsList
local P=progress("Creating audio, part 1 of "..total.."...")
local written=0
local fmt={rate=24000,ch=1}
local results,nextJob,nextWrite,inflight,failure,ended={},1,1,0,nil,false
local workers=1
local step,launch,flush,check
local function finalize()
pcall(function()writeHeader(raf,written,fmt)end)
pcall(function()raf.close()end)
scanFile(path)
local dl=downloadDir()
if path:sub(1,#DIR)==DIR then pcall(copyToDownloads,path)end
end
local function notify(title,text,after)
setStatus("")
clearCancel()
P.close()
if P.isHidden()then toast(title..". "..text:sub(1,150))else message(title,text,after or mainMenu)end
end
function step(i)
if failure and not stopped(P)then
finalize()
local emsg=failure.msg
if written>0 then
cfg.lastFile=path
saveJob()
notify("Audio stopped at part "..failure.i.." of "..total,
emsg.."\n\nThe first "..(i-1).." parts were saved in:\n"..path,function()resultMenu(path)end)
else
pcall(function()File(path).delete()end)
notify("Audio failed",emsg,mainMenu)
end
return
end
if stopped(P)then
finalize()
if written>0 then
cfg.lastFile=path
setStatus("")
saveJob()
clearCancel()
P.close()
if P.isHidden()then toast("Audio job cancelled. "..(i-1).." parts were saved.")
else message("Cancelled","The first "..(i-1).." parts were saved in:\n"..path,function()resultMenu(path)end)end
else
pcall(function()File(path).delete()end)
notify("Cancelled","Audio job cancelled.",mainMenu)
end
return
end
if i>total then
finalize()
cfg.lastFile=path
saveJob()
local secs=math.floor(written/(fmt.rate*fmt.ch*2))
local note="Done. About "..math.floor(secs/60).." min "..(secs%60).." sec. Saved in "..path
local function finish(fp,extra)
cfg.lastFile=fp
cfg.taskStatus=""
saveJob()
clearCancel()
P.close()
if P.isHidden()then
toast("Your audio is ready. "..note..(extra or"")..". Open the plugin and choose Last audio.")
else
resultMenu(fp,note..(extra or""))
end
end
local function afterMix(fp,extra)
if(cfg.fileType or 1)==1 and fp:lower():match("%.wav$")then
P.set("Converting to M4A...")
setStatus("Converting to M4A",95)
work(function()return encodeM4A(fp)end,function(ok2,res2,err2)
if ok2 and res2 then
pcall(function()File(fp).delete()end)
if fp~=path then pcall(function()File(path).delete()end)end
finish(res2,extra)
else
toast("M4A conversion failed, the WAV file is kept. "..tostring(ok2 and err2 or res2))
finish(fp,extra)
end
end)
else
finish(fp,extra)
end
end
if has(cfg.musicPath)then
P.set("Adding background music...")
setStatus("Adding background music")
work(function()return mixMusicFile(path)end,function(ok,res,err)
if ok and res then afterMix(res,". Background music added")
else
toast("Music could not be added: "..tostring(ok and err or res))
afterMix(path)
end
end)
else
afterMix(path)
end
return
end
end
local function report()
local label="Creating audio, "..(nextWrite-1).." of "..total.." parts ready"
P.set(label.."...")
setStatus(label,math.floor((nextWrite-1)*100/total))
end
function flush()
while results[nextWrite]and not failure do
local r=results[nextWrite]
results[nextWrite]=nil
local n,err=writePart(raf,r,jobsList[nextWrite].pause,fmt,nextWrite==1)
if not n then
failure={i=nextWrite,msg=tostring(err)}
break
end
written=written+n
if cfg.announce then
pcall(function()
if P.dlg and P.dlg.isShowing()then
P.dlg.getWindow().getDecorView().announceForAccessibility("Part "..nextWrite.." of "..total.." finished")
end
end)
if P.isHidden()then toast("Part "..nextWrite.." of "..total.." finished")end
end
nextWrite=nextWrite+1
end
report()
end
function check()
if ended then return end
if stopped(P)or failure then
if inflight==0 then ended=true;step(nextWrite)end
return
end
if nextWrite>total then ended=true;step(total+1);return end
launch()
end
function launch()
while inflight<workers and nextJob<=total and not failure and not stopped(P)do
local i=nextJob
nextJob=nextJob+1
inflight=inflight+1
work(function()
return runAttempts(ttsAttempts(jobsList[i].text,jobsList[i].voice,jobsList[i].style),parseAudio,"tts")
end,function(ok,res,err)
inflight=inflight-1
if ok and res then
results[i]=res
elseif not stopped(P)and not failure then
failure={i=i,msg=tostring(ok and err or res)}
end
flush()
check()
end)
end
end
report()
launch()
end
local function pickVoice(title,current,cb,back)
local e={}
for _,v in ipairs(VOICES)do
e[#e+1]={v[1]..", "..v[2]..", "..v[3]..(v[1]==current and" (current)"or""),
function()cb(v[1])end}
end
menu(title,e,back)
end
local rosterMenu
local function speakerMenu(kind,sp)
local label=kind=="hosts"and"Host"or"Guest"
local back=function()rosterMenu(kind)end
menu(label..": "..sp.name..", voice "..voiceLabel(sp.voice),{
{"Rename",function()
ask("Name","Speaker name",sp.name,function(s)
s=trim((s:gsub(":"," ")))
if s==""then toast("Name cannot be empty")
elseif nameTaken(s,sp)then toast("This name is already used")
else sp.name=s;save()end
speakerMenu(kind,sp)
end,function()speakerMenu(kind,sp)end)
end},
{"Change voice",function()
pickVoice("Voice for "..sp.name,sp.voice,function(v)
sp.voice=v;save();speakerMenu(kind,sp)
end,function()speakerMenu(kind,sp)end)
end},
{"Remove",function()
confirm("Remove "..sp.name.."?",function()
for i,x in ipairs(cfg[kind])do if x==sp then table.remove(cfg[kind],i)break end end
save();rosterMenu(kind)
end,function()speakerMenu(kind,sp)end)
end},
},back)
end
function rosterMenu(kind)
local label=kind=="hosts"and"Host"or"Guest"
local list=cfg[kind]
local e={}
for i,sp in ipairs(list)do
e[#e+1]={label.." "..i..": "..sp.name..", voice "..voiceLabel(sp.voice),
function()speakerMenu(kind,sp)end}
end
if#list<MAX_PER_GROUP then
e[#e+1]={"Add "..label:lower().." ("..#list.." of "..MAX_PER_GROUP..")",function()
ask(label.." name","Speaker name",label.." "..(#list+1),function(s)
s=trim((s:gsub(":"," ")))
if s==""then toast("Name cannot be empty");rosterMenu(kind);return end
if nameTaken(s,nil)then toast("This name is already used");rosterMenu(kind);return end
pickVoice("Voice for "..s,nil,function(v)
list[#list+1]={name=s,voice=v}
save();toast(label.." added");rosterMenu(kind)
end,function()rosterMenu(kind)end)
end,function()rosterMenu(kind)end)
end}
else
e[#e+1]={"Maximum of "..MAX_PER_GROUP.." reached",function()rosterMenu(kind)end}
end
menu(label.."s ("..#list.." of "..MAX_PER_GROUP..")",e,mainMenu)
end
local modelPicker,modelsMenu
function modelPicker(kind)
local isTts=kind=="tts"
local cur=isTts and trim(cfg.ttsModel)or trim(cfg.scriptModel)
local found=(cache.models and(isTts and cache.models.tts or cache.models.text))or(isTts and DEFAULT_TTS or DEFAULT_TEXT)
local function set(v)
if isTts then cfg.ttsModel=v else cfg.scriptModel=v end
cache.pref={}
save()
toast("Model saved: "..(v==""and"automatic"or v))
modelsMenu()
end
local e={{"Automatic (recommended, tries the best models for you)"..(cur==""and" (current)"or""),function()set("")end}}
for _,m in ipairs(found)do
e[#e+1]={m..(m==cur and" (current)"or""),function()set(m)end}
end
e[#e+1]={"Load the model list from my API key (needs internet)",function()
if#activeKeys()==0 then toast("Add an API key first");modelPicker(kind);return end
clearCancel()
local P=progress("Loading models from Google...")
work(function()
cache.models=nil
ensureModels()
return true
end,function()
P.close()
toast("Models loaded")
modelPicker(kind)
end)
end}
e[#e+1]={"Type a model name manually",function()
ask("Model name","For example gemini-3.5-flash",cur,function(v)
set(trim(v))
end,function()modelPicker(kind)end)
end}
menu(isTts and"Audio (TTS) model"or"Script (text) model",e,modelsMenu)
end
function modelsMenu()
local function nm(v)v=trim(v);return v==""and"automatic"or v end
menu("AI models",{
{"Audio model: "..nm(cfg.ttsModel)..". Tap to choose",function()modelPicker("tts")end},
{"Script model: "..nm(cfg.scriptModel)..". Tap to choose",function()modelPicker("text")end},
},mainMenu)
end
local function maskKey(k)
k=trim(k)
if k==""then return"not set"end
return"set, ends with "..k:sub(-4)
end
local settingsMenu
function settingsMenu()
local e={}
for i=1,3 do
e[#e+1]={"API key "..i..": "..maskKey(cfg.keys[i])..". Tap to change",function()
ask("API key "..i,"Paste the Gemini API key. Leave empty to remove",cfg.keys[i],function(s)
cfg.keys[i]=trim(s);save();toast("Key "..i.." saved");settingsMenu()
end,settingsMenu)
end}
end
e[#e+1]={"Choose AI models (audio and script)",function()modelsMenu()end}
e[#e+1]={"Test all keys",function()
local keys=activeKeys()
if#keys==0 then toast("No keys set");settingsMenu();return end
clearCancel()
local P=progress("Testing "..#keys.." keys...")
work(function()
local out={}
for i,k in ipairs(keys)do
local code,text=http("GET",BASE.."/models?pageSize=1",k,nil)
if not code then out[#out+1]="Key "..i..": network error"
elseif code==200 then out[#out+1]="Key "..i.." (ends "..k:sub(-4).."): works"
else out[#out+1]="Key "..i.." (ends "..k:sub(-4).."): "..errMsg(text,code)end
end
cache.models=nil
return table.concat(out,"\n")
end,function(ok,res)
P.close()
message("Key test",tostring(res),settingsMenu)
end)
end}
menu("API keys and models",e,mainMenu)
end
local function pickMusicFromSystem(onPick,onFail)
local isAct=false
pcall(function()isAct=luajava.instanceof(ctx,bind("android.app.Activity"))end)
if not isAct then onFail();return end
local ok=pcall(function()
local i=Intent(Intent.ACTION_OPEN_DOCUMENT)
i.addCategory(Intent.CATEGORY_OPENABLE)
i.setType("audio/*")
pendingMusic=onPick
function onActivityResult(req,res,data)
if req~=7712 then return end
local cb=pendingMusic
pendingMusic=nil
if res~=-1 or not data or not cb then mainMenu();return end
local uri=data.getData()
cb(tostring(uri),true,tostring(uri):match("([^/%%:]+)$")or"music")
end
ctx.startActivityForResult(i,7712)
end)
if not ok then onFail()end
end
local Arrays=bind("java.util.Arrays")
local AUDIO_EXT={mp3=true,wav=true,m4a=true,aac=true,ogg=true,flac=true,opus=true,mp4=true,amr=true}
local function browseMusic(path)
local dirs,files={},{}
pcall(function()
local arr=File(path).listFiles()
if arr then
local l=Arrays.asList(arr)
for i=0,l.size()-1 do
local x=l.get(i)
local nm=tostring(x.getName())
if nm:sub(1,1)~="."then
if x.isDirectory()then dirs[#dirs+1]=nm
else
local ext=nm:match("%.(%w+)$")
if ext and AUDIO_EXT[ext:lower()]then files[#files+1]=nm end
end
end
end
end
end)
table.sort(dirs,function(a,b)return a:lower()<b:lower()end)
table.sort(files,function(a,b)return a:lower()<b:lower()end)
local e={}
for _,f in ipairs(files)do
e[#e+1]={f,function()
local ok,err=storeMusic(path.."/"..f,false,f)
toast(ok and("Music selected: "..f)or("Cannot use this file: "..tostring(err)))
mainMenu()
end}
end
for _,d in ipairs(dirs)do
e[#e+1]={"Folder: "..d,function()browseMusic(path.."/"..d)end}
end
local parent=path:match("^(.*)/[^/]+$")
if parent and parent~=""then e[#e+1]={"Go up one folder",function()browseMusic(parent)end}end
menu("Select music, "..#files.." audio files here",e,mainMenu)
end
local function driveUrl(text)
local id=text:match("/d/([%w_%-]+)")or text:match("[?&]id=([%w_%-]+)")
if id then return"https://drive.usercontent.google.com/download?id="..id.."&export=download&confirm=t"end
local u=text:match("(https?://%S+)")
return u
end
local function downloadMusic(url)
local dest=DIR.."/bg_music.bin"
local u=luajava.newInstance("java.net.URL",url)
local c=u.openConnection()
c.setConnectTimeout(30000)
c.setReadTimeout(120000)
local code=c.getResponseCode()
if code>=400 then error("Download failed, HTTP "..code..". Make sure the file is shared with anyone who has the link.")end
local ctype=tostring(c.getContentType()or"")
if ctype:lower():find("text/html",1,true)then
error("Google Drive did not give the file. Share the file with 'Anyone with the link' and copy the link again.")
end
local fin=c.getInputStream()
local fout=luajava.newInstance("java.io.FileOutputStream",dest)
local buf=RArray.newInstance(ByteT,65536)
local total=0
local n=fin.read(buf)
while n~=nil and n>0 do
fout.write(buf,0,n)
total=total+n
n=fin.read(buf)
end
fout.flush();fout.close();fin.close()
if total<4000 then error("The downloaded file is too small")end
return total
end
local function useCopiedLink()
local c=clipText()
local url=c and driveUrl(c)
if not url then
message("No link found","Copy the Google Drive link of your song first. In Google Drive, open the three dots menu of the song and choose Copy link. The file must be shared with 'Anyone with the link'.",musicMenu)
return
end
clearCancel()
local P=progress("Downloading the music from the link...")
work(function()return downloadMusic(url)end,function(ok,res,err)
P.close()
if ok and res then
cfg.musicPath=DIR.."/bg_music.bin"
cfg.musicName="Google Drive music"
save()
toast("Music selected from the link")
mainMenu()
else
message("Could not download",tostring(ok and err or res),musicMenu)
end
end)
end
local function openDriveAndExit()
local ok,err=pcall(function()
local pm=ctx.getPackageManager()
local i=pm.getLaunchIntentForPackage("com.google.android.apps.docs")
if not i then i=Intent(Intent.ACTION_VIEW,Uri.parse("https://drive.google.com"))end
i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
ctx.startActivity(i)
end)
if not ok then toast("Cannot open Google Drive: "..tostring(err))end
end
local function volPick(title,key,extra)
local e={}
for _,v in ipairs({0,3,5,8,10,15,20,25,30,40,50,60,80,100})do
e[#e+1]={v.." percent"..(cfg[key]==v and" (current)"or""),function()
cfg[key]=v;save();toast(title..": "..v.." percent");musicMenu("volumes")
end}
end
menu(title..(extra and(", "..extra)or""),e,function()musicMenu("volumes")end)
end
local function secPick(title,key)
local e={}
for _,v in ipairs({0,1,2,3,5,8,10})do
e[#e+1]={v.." seconds"..(cfg[key]==v and" (current)"or""),function()
cfg[key]=v;save();toast(title..": "..v.." seconds");musicMenu("volumes")
end}
end
menu(title,e,function()musicMenu("volumes")end)
end
function musicMenu(page)
if page=="volumes"then
menu("Volume settings",{
{"Voice volume: "..cfg.volVoice.." percent",function()volPick("Voice volume","volVoice")end},
{"Music volume in silence (when nobody speaks): "..cfg.volSilence.." percent",
function()volPick("Music volume in silence","volSilence")end},
{"Music volume while speaking: "..cfg.volSpeak.." percent",
function()volPick("Music volume while speaking","volSpeak","used when smart ducking is on")end},
{"Intro and outro music volume: "..cfg.volIntro.." percent",
function()volPick("Intro and outro music volume","volIntro")end},
{"Music before the voice starts (intro): "..cfg.introSec.." seconds",
function()secPick("Intro length","introSec")end},
{"Music after the voice ends (outro): "..cfg.outroSec.." seconds",
function()secPick("Outro length","outroSec")end},
},function()musicMenu()end)
return
end
local function again()musicMenu()end
menu("Background music and smart filtering",{
{"Select background music from Google Drive (the plugin closes and Drive opens)",function()
pickMusicFromSystem(function(src,isUri,name)
local ok,err=storeMusic(src,isUri,name)
toast(ok and("Music selected: "..name)or("Cannot use this file: "..tostring(err)))
mainMenu()
end,function()openDriveAndExit()end)
end},
{"Use the Google Drive link I copied (after copying the link in Drive, open the plugin again)",useCopiedLink},
{"Choose music from the phone storage (Download folder)",function()browseMusic(downloadDir())end},
{"Volume settings: voice, music in silence, music while speaking, intro and outro",function()musicMenu("volumes")end},
{"Smart ducking: "..(cfg.duck and"on"or"off")..". Music gets quieter while someone speaks. Tap to change",
function()cfg.duck=not cfg.duck;save();again()end},
{"Fade in and fade out: "..(cfg.fade and"on"or"off")..". Tap to change",
function()cfg.fade=not cfg.fade;save();again()end},
{"Smart text filtering: "..(cfg.smartText and"on"or"off")
..". Removes links, emojis and extra symbols before speaking. Tap to change",
function()cfg.smartText=not cfg.smartText;save();again()end},
{"Remove background music",function()
cfg.musicPath="";cfg.musicName="";save();toast("Background music removed");again()
end},
},mainMenu)
end
local function chooseStyle()
local list=cfg.mode=="single"and STYLES or PSTYLES
local cur=cfg.mode=="single"and cfg.style or cfg.pstyle
local e={}
for i,s in ipairs(list)do
e[#e+1]={s[1]..(i==cur and" (current)"or""),function()
if cfg.mode=="single"then cfg.style=i else cfg.pstyle=i end
if cfg.mode=="single"and s[2]=="__custom__"then
ask("Your own style","For example: slow, deep and mysterious",cfg.customStyle,function(t)
cfg.customStyle=trim(t);save();mainMenu()
end,mainMenu)
else
save();mainMenu()
end
end}
end
menu("Choose style",e,mainMenu)
end
local function chooseVoiceStyle()
local e={}
for i,s in ipairs(STYLES)do
e[#e+1]={s[1]..(i==cfg.style and" (current)"or""),function()
cfg.style=i
if s[2]=="__custom__"then
ask("Your own style","For example: slow, deep and mysterious",cfg.customStyle,function(t)
cfg.customStyle=trim(t);save();mainMenu()
end,mainMenu)
else
save();mainMenu()
end
end}
end
menu("Voice style (speaking style)",e,mainMenu)
end
local function chooseDuration()
local function set(v)cfg.durationMin=v;save();mainMenu()end
menu("Select script duration",{
{"Automatic (as long as the material needs)"..(cfg.durationMin==0 and" (current)"or""),function()set(0)end},
{"1 minute"..(cfg.durationMin==1 and" (current)"or""),function()set(1)end},
{"5 minutes"..(cfg.durationMin==5 and" (current)"or""),function()set(5)end},
{"10 minutes"..(cfg.durationMin==10 and" (current)"or""),function()set(10)end},
{"15 minutes"..(cfg.durationMin==15 and" (current)"or""),function()set(15)end},
{"Custom minutes (any number, for example 55, 60, 80)",function()
ask("Custom minutes","For example 55, 60 or 80",cfg.durationMin>0 and tostring(cfg.durationMin)or"",function(t)
local n=tonumber(trim(t))
if n and n>=1 and n<=240 then set(math.floor(n))else toast("Enter a number from 1 to 240");mainMenu()end
end,mainMenu)
end},
},mainMenu)
end
-- ===== MODIFIED myAudios: showMulti declared forward =====
local function myAudios()
local list={}
local seen={}
local dirs={publicDir("Music").."/Text to Voice Studio",publicDir("Download").."/Text to Voice Studio",
publicDir("Documents").."/Text to Voice Studio",downloadDir().."/GeminiAudio",downloadDir().."/Gemini Audio Studio",DIR}
for _,d in ipairs(dirs)do
pcall(function()
local arr=File(d).listFiles()
if arr then
local l=bind("java.util.Arrays").asList(arr)
for i=0,l.size()-1 do
local x=l.get(i)
local nm=tostring(x.getName())
local full=d.."/"..nm
if(nm:lower():match("%.wav$")or nm:lower():match("%.m4a$"))and not seen[full]then
seen[full]=true
list[#list+1]={nm,full,x.lastModified()}
end
end
end
end)
end
table.sort(list,function(a,b)return a[3]>b[3]end)
if#list==0 then toast("No audios saved yet");mainMenu();return end
local reopen
local showNormal
local showMulti
reopen=function() myAudios() end

showMulti=function(selected)
local entries={}
for i,f in ipairs(list)do
local mark=selected[i]and"[x] "or"[ ] "
entries[#entries+1]={mark..f[1],function()
if selected[i]then selected[i]=nil else selected[i]=true end
showMulti(selected)
end}
end
entries[#entries+1]={"--- Select All ---",function()
for i=1,#list do selected[i]=true end
showMulti(selected)
end}
local count=0
for i=1,#list do if selected[i]then count=count+1 end end
if count>0 then
entries[#entries+1]={"--- Delete selected ("..count..") ---",function()
confirm("Delete "..count.." selected audio(s)?",function()
local deleted=0
for i=1,#list do
if selected[i]then
local ok,err=pcall(function()
local del=File(list[i][2]).delete()
if not del then error("Could not delete")end
end)
if ok then
if cfg.lastFile==list[i][2]then cfg.lastFile="";saveJob()end
deleted=deleted+1
else
toast("Failed: "..tostring(err))
end
end
end
toast("Deleted "..deleted.." file(s)")
reopen()
end,function()showMulti(selected)end)
end}
end
local b=AlertDialog.Builder(ctx)
b.setTitle("Select audios ("..#list.." total)")
local lv=ListView(ctx)
local ad=ArrayAdapter(ctx,LAYOUT)
for _,e in ipairs(entries)do ad.add(e[1])end
lv.setAdapter(ad)
b.setView(lv)
b.setNegativeButton("Cancel",onClick(function()reopen()end))
local dlg=b.create()
lv.setOnItemClickListener(luajava.createProxy("android.widget.AdapterView$OnItemClickListener",{
onItemClick=function(p,v,pos,id)
dlg.dismiss()
local ok,err=pcall(entries[pos+1][2])
if not ok then toast("Error: "..tostring(err))end
end}))
showDlg(dlg)
end

showNormal=function()
local entries={}
for _,f in ipairs(list)do
entries[#entries+1]={f[1],function()resultMenu(f[2])end}
end
local b=AlertDialog.Builder(ctx)
b.setTitle("My audios ("..#list..")")
local lv=ListView(ctx)
local ad=ArrayAdapter(ctx,LAYOUT)
for _,e in ipairs(entries)do ad.add(e[1])end
lv.setAdapter(ad)
b.setView(lv)
b.setNegativeButton("Main menu",onClick(function()mainMenu()end))
local dlg=b.create()
lv.setOnItemClickListener(luajava.createProxy("android.widget.AdapterView$OnItemClickListener",{
onItemClick=function(p,v,pos,id)
dlg.dismiss()
local ok,err=pcall(entries[pos+1][2])
if not ok then toast("Error: "..tostring(err))end
end}))
lv.setOnItemLongClickListener(luajava.createProxy("android.widget.AdapterView$OnItemLongClickListener",{
onItemLongClick=function(p,v,pos,id)
local f=list[pos+1]
if not f then return true end
dlg.dismiss()
local function showOptions()
local b2=AlertDialog.Builder(ctx)
b2.setTitle(f[1])
local lv2=ListView(ctx)
local ad2=ArrayAdapter(ctx,LAYOUT)
ad2.add("Select")
ad2.add("Rename")
ad2.add("Delete")
lv2.setAdapter(ad2)
b2.setView(lv2)
b2.setNegativeButton("Cancel",onClick(function()reopen()end))
local dlg2=b2.create()
lv2.setOnItemClickListener(luajava.createProxy("android.widget.AdapterView$OnItemClickListener",{
onItemClick=function(p2,v2,pos2,id2)
dlg2.dismiss()
if pos2==0 then
showMulti({})
elseif pos2==1 then
local oldName=f[1]
local dir=oldName:match("^(.*)/[^/]+$") or f[2]:match("^(.*)/[^/]+$")
local ext=oldName:match("(%.[^%.]+)$") or""
local base=oldName:sub(1,#oldName-#ext)
ask("Rename audio","New name without extension",base,function(s)
s=trim(s)
if s==""then toast("Name cannot be empty");reopen();return end
s=s:gsub("[/\\]"," ")
local newName=s..ext
local newPath=dir.."/"..newName
local ok,err=pcall(function()
local oldFile=File(f[2])
local newFile=File(newPath)
if newFile.exists()then error("A file with this name already exists")end
local renamed=oldFile.renameTo(newFile)
if not renamed then error("Could not rename the file")end
end)
if ok then
scanFile(newPath)
if cfg.lastFile==f[2]then cfg.lastFile=newPath;saveJob()end
toast("Renamed to "..newName)
else
toast("Rename failed: "..tostring(err))
end
reopen()
end,function()reopen()end)
elseif pos2==2 then
confirm("Delete "..f[1].."?",function()
local ok,err=pcall(function()
local del=File(f[2]).delete()
if not del then error("Could not delete the file")end
end)
if ok then
toast("Deleted "..f[1])
if cfg.lastFile==f[2]then cfg.lastFile="";saveJob()end
else
toast("Delete failed: "..tostring(err))
end
reopen()
end,function()showOptions()end)
end
end}))
showDlg(dlg2)
end
showOptions()
return true
end}))
showDlg(dlg)
end

showNormal()
end
-- ===== END MODIFIED =====
local function mainAudiosAgain()
myAudios()
end
local function outputMenu()
local function again()outputMenu()end
local PAUSES={{"Very short (0.1 second)",100},{"Short (0.3 second)",300},{"Normal (0.5 second)",500},
{"Long (0.8 second)",800},{"Very long (1 second)",1000}}
local pname="custom"
for _,p in ipairs(PAUSES)do if p[2]==cfg.partPause then pname=p[1]end end
menu("Output settings",{
{"Save folder: "..SAVE_FOLDERS[cfg.saveDir][1]..". Tap to change",function()
local e={}
for i,f in ipairs(SAVE_FOLDERS)do
e[#e+1]={f[1]..(i==cfg.saveDir and" (current)"or""),function()cfg.saveDir=i;save();again()end}
end
menu("Save folder",e,again)
end},
{"File type: "..((cfg.fileType or 1)==1 and"M4A (small file)"or"WAV (very large, best quality)")..". Tap to change",function()
menu("File type",{
{"M4A (small file, recommended)"..(cfg.fileType==1 and" (current)"or""),function()cfg.fileType=1;save();again()end},
{"WAV (very large file, best quality for editing)"..(cfg.fileType==2 and" (current)"or""),function()cfg.fileType=2;save();again()end},
},again)
end},
{"Pause between parts: "..pname..". Tap to change",function()
local e={}
for _,p in ipairs(PAUSES)do
e[#e+1]={p[1]..(p[2]==cfg.partPause and" (current)"or""),function()cfg.partPause=p[2];save();again()end}
end
menu("Pause between parts",e,again)
end},
{"Parts made at the same time: "..((cfg.parallel or 0)==0 and"automatic"or tostring(cfg.parallel)).." (this version makes one part at a time to stay stable). Tap to change",function()
local e={{"Automatic (one per API key, up to 3)",function()cfg.parallel=0;save();again()end}}
for n=1,4 do
e[#e+1]={n..(n==1 and" part (slowest, safest)"or" parts"),function()cfg.parallel=n;save();again()end}
end
menu("Parts made at the same time",e,again)
end},
{"Announce each finished part: "..(cfg.announce and"on"or"off")..". Tap to change",function()
cfg.announce=not cfg.announce;save();again()
end},
},mainMenu)
end
local function chooseLang()
local e={}
for i,l in ipairs(LANGS)do
e[#e+1]={l[1]..(i==cfg.lang and" (current)"or""),function()
cfg.lang=i;save();mainMenu()
end}
end
menu("Script language",e,mainMenu)
end
local function chooseGreet()
local e={}
for i,g in ipairs(GREETS)do
e[#e+1]={g[1]..(i==cfg.greet and" (current)"or""),function()
cfg.greet=i
if i==4 then
ask("Your opening line","For example: Assalam o Alaikum dosto",cfg.greetCustom,function(s)
cfg.greetCustom=trim(s);save();mainMenu()
end,mainMenu)
else
save();mainMenu()
end
end}
end
menu("Opening and closing of the script",e,mainMenu)
end
local function chooseMode()
menu("Select mode",{
{"Single speaker (story, one narrator)"..(cfg.mode=="single"and" (current)"or""),function()
cfg.mode="single";save();mainMenu()
end},
{"Podcast mode (up to 10 hosts and 10 guests)"..(cfg.mode=="podcast"and" (current)"or""),function()
cfg.mode="podcast";save();mainMenu()
end},
},mainMenu)
end
local function aboutMenu()
local b=AlertDialog.Builder(ctx)
b.setTitle("Help and Feedback")
b.setMessage(APP_NAME
.."\n\nTurn any text into a professional script with AI, then into natural audio with Gemini voices. Single speaker story mode and podcast mode with up to 10 hosts and 10 guests."
.."\n\nDeveloper: "..DEV_NAME
.."\nWhatsApp: "..DEV_PHONE
.."\nEmail: "..DEV_EMAIL
.."\n\nFor help, suggestions or bug reports, contact the developer on WhatsApp or send your feedback by email.")
b.setPositiveButton("Open WhatsApp",onClick(function()
local i=Intent(Intent.ACTION_VIEW,Uri.parse("https://wa.me/"..DEV_WA))
i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
ctx.startActivity(i)
end))
b.setNeutralButton("Send Feedback by Email",onClick(function()
local subject=APP_NAME.." - Feedback"
local body="Assalam o Alaikum,\n\n"
.."I am using "..APP_NAME..".\n\n"
.."My feedback / suggestion / bug report:\n\n"
.."(Please write here)\n\n"
.."Thanks."
local uri=Uri.parse("mailto:"..DEV_EMAIL
.."?subject="..Uri.encode(subject)
.."&body="..Uri.encode(body))
local ok=pcall(function()
local i=Intent(Intent.ACTION_SENDTO,uri)
i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
ctx.startActivity(i)
end)
if not ok then
pcall(function()
local i=Intent(Intent.ACTION_SEND)
i.setType("message/rfc822")
i.putExtra(Intent.EXTRA_EMAIL,{DEV_EMAIL})
i.putExtra(Intent.EXTRA_SUBJECT,subject)
i.putExtra(Intent.EXTRA_TEXT,body)
local c=Intent.createChooser(i,"Send feedback by email")
c.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
ctx.startActivity(c)
end)
end
end))
b.setNegativeButton("Close",onClick(function()mainMenu()end))
showDlg(b.create())
end

-- ============================================================
-- MORE OPTIONS MENU (all settings consolidated here)
-- ============================================================
local moreOptionsMenu
function moreOptionsMenu()
local e={}
e[#e+1]={"API keys and AI models",settingsMenu}
e[#e+1]={"AI models: audio "..(trim(cfg.ttsModel)==""and"automatic"or cfg.ttsModel)
..", script "..(trim(cfg.scriptModel)==""and"automatic"or cfg.scriptModel),modelsMenu}
e[#e+1]={"Output settings: save folder, file type, pause, announce",outputMenu}
e[#e+1]={"Background music and smart filtering: "..(has(cfg.musicName)and cfg.musicName or"no music"),musicMenu}
e[#e+1]={"Copy script",function()
if cfg.script==""then toast("No script yet. Create script first")else copy(cfg.script)end
mainMenu()
end}
e[#e+1]={"Clear text",function()
confirm("Clear the text you typed?",function()cfg.text="";save();toast("Text cleared");mainMenu()end,mainMenu)
end}
e[#e+1]={"Help and Feedback",aboutMenu}
menu("More Options",e,mainMenu)
end

function mainMenu()
loadJob()
local e={}
local single=cfg.mode=="single"
if has(cfg.taskStatus)then
e[#e+1]={"Background job: "..cfg.taskStatus..". Tap for options",function()
menu("Background job",{
{"Refresh status",function()mainMenu()end},
{"Cancel the background job",function()setCancel();toast("Cancel requested");mainMenu()end},
{"Clear this status (use only if no job is running)",function()
cfg.taskStatus="";saveJob();clearCancel();mainMenu()
end},
},mainMenu)
end}
end
e[#e+1]={"["..(cfg.taskPct or 0).." percent] Status: "..(has(cfg.taskStatus)and cfg.taskStatus or"Ready"),function()mainMenu()end}
e[#e+1]={"Select mode. Current: "..(single and"Single speaker"or"Podcast"),chooseMode}
if single then
e[#e+1]={"Narrator voice: "..voiceLabel(cfg.voice)..". Tap to change",function()
pickVoice("Narrator voice",cfg.voice,function(v)cfg.voice=v;save();mainMenu()end,mainMenu)
end}
else
e[#e+1]={"Hosts ("..#cfg.hosts.." of "..MAX_PER_GROUP..")",function()rosterMenu("hosts")end}
e[#e+1]={"Guests ("..#cfg.guests.." of "..MAX_PER_GROUP..")",function()rosterMenu("guests")end}
end
e[#e+1]={(single and"Style: "or"Podcast style: ")..(single and STYLES[cfg.style][1]or PSTYLES[cfg.pstyle][1])..". Tap to change",chooseStyle}
if not single then
e[#e+1]={"Voice style: "..STYLES[cfg.style][1]..". Tap to change",chooseVoiceStyle}
end
e[#e+1]={"Script duration: "..(cfg.durationMin==0 and"automatic"or(cfg.durationMin.." minutes"))..". Tap to change",chooseDuration}
e[#e+1]={"Script language: "..LANGS[cfg.lang][1]..". Tap to change",chooseLang}
e[#e+1]={"Opening and closing: "..GREETS[cfg.greet][1]..". Tap to change",chooseGreet}
e[#e+1]={"Type a topic to create a script, or paste your script ("..#cfg.text.." characters, unlimited)",function()
ask("Your text","Type or paste your text here",cfg.text,function(s)
cfg.text=s;save();mainMenu()
end,mainMenu)
end}
e[#e+1]={"Paste text from clipboard",function()
local c=clipText()
if c and trim(c)~=""then cfg.text=c;save();toast(#c.." characters pasted")
else toast("Clipboard is empty or not readable")end
mainMenu()
end}
e[#e+1]={scriptValid()and"Enhance script again with AI"or"Create script",createScript}
e[#e+1]={"View or edit script ("..#cfg.script.." characters"..(scriptValid()and", ready"or", not ready")..")",function()
if cfg.script==""then toast("No script yet. Create script first");mainMenu();return end
ask("Edit script","Script",cfg.script,function(s)
if trim(s)~=""then
cfg.script=s
cfg.scriptSrc=cfg.text
cfg.scriptMode=cfg.mode
cfg.scriptRoster=rosterSig()
saveJob();toast("Script saved")
end
mainMenu()
end,mainMenu)
end}
e[#e+1]={"Generate audio",generateAudio}
e[#e+1]={"My audios",myAudios}
if cfg.lastFile~=""then
e[#e+1]={"Last audio: play, download or share",function()resultMenu(cfg.lastFile)end}
end
e[#e+1]={"More Options: API keys, AI models, output settings, music, help",moreOptionsMenu}
menu(APP_NAME,e,nil,"Exit")
end
loadCfg()
mainMenu()

require "import"
import "com.androlua.Http"
import "com.androlua.LuaDialog"
import "android.widget.Toast"
import "android.os.Handler"
import "android.os.Looper"
import "java.lang.Thread"
import "java.lang.Runnable"
import "java.lang.System"
import "java.io.File"
import "android.content.Context"
import "android.media.ToneGenerator"
import "android.media.AudioManager"
import "android.os.Vibrator"
import "android.os.Build"
import "android.os.VibrationEffect"

local CURRENT_VERSION = "3.0"
local VERSION_URL = "https://raw.githubusercontent.com/hafizahmeda175-cpu/Google-Gemini-text-to-speech-/main/Version.txt"
local UPDATE_CODE_URL = "https://raw.githubusercontent.com/hafizahmeda175-cpu/Google-Gemini-text-to-speech-/main/main.lua"
local PLUGIN_PATH = (function()
    local src = debug.getinfo(1, "S").source
    return src and src:match("^@?(.*)$") or ""
end)()
local updateInProgress = false

local prefs = (service or activity).getSharedPreferences("AutoUpdatePrefs", Context.MODE_PRIVATE)

local function playNotification()
    pcall(function()
        local tone = ToneGenerator(AudioManager.STREAM_NOTIFICATION, 100)
        tone.startTone(ToneGenerator.TONE_PROP_ACK, 100)
        local vibrator = (service or activity).getSystemService(Context.VIBRATOR_SERVICE)
        if vibrator then
            if Build.VERSION.SDK_INT >= 26 then
                vibrator.vibrate(VibrationEffect.createOneShot(200, VibrationEffect.DEFAULT_AMPLITUDE))
            else
                vibrator.vibrate(200)
            end
        end
    end)
end

local function trim(s)
    if s == nil then return "" end
    return tostring(s):gsub("^%s*(.-)%s*$", "%1")
end

local function showUpdateErrorDialog(title, message)
    Handler(Looper.getMainLooper()).post(Runnable({
        run = function()
            local errorDialog = LuaDialog(service or activity)
            errorDialog.setTitle(title)
            errorDialog.setMessage(message)
            errorDialog.setButton("OK", function()
                errorDialog.dismiss()
            end)
            errorDialog.show()
        end
    }))
end

local function checkAndShowNewFeatures()
    -- No new features provided
end

local function performUpdate(mainCode, onlineVersion)
    if not mainCode or trim(mainCode) == "" then
        showUpdateErrorDialog("Update Failed", "Main plugin code is empty.")
        return
    end
    
    updateInProgress = true
    
    local function updateProcess()
        local currentFileSrc = debug.getinfo(1, "S").source
        local currentFilePath = currentFileSrc and currentFileSrc:match("^@?(.*)$") or ""
        
        if currentFilePath ~= "" and currentFilePath ~= PLUGIN_PATH then
            pcall(function()
                os.rename(currentFilePath, PLUGIN_PATH)
            end)
        end
        
        local success = false
        local tempPath = PLUGIN_PATH .. ".temp_update"
        local f = io.open(tempPath, "w")
        if f then
            f:write(mainCode)
            f:close()
            
            local fileExists = io.open(PLUGIN_PATH, "r")
            if fileExists then
                fileExists:close()
                local delSuccess = pcall(function()
                    os.remove(PLUGIN_PATH)
                end)
                if delSuccess then
                    local renameSuccess = pcall(function()
                        os.rename(tempPath, PLUGIN_PATH)
                    end)
                    if renameSuccess then
                        success = true
                    end
                end
            else
                local renameSuccess = pcall(function()
                    os.rename(tempPath, PLUGIN_PATH)
                end)
                if renameSuccess then
                    success = true
                end
            end
            
            if not success then
                pcall(function() os.remove(tempPath) end)
            end
        end
        
        if success then
            updateInProgress = false
            Handler(Looper.getMainLooper()).post(Runnable({
                run = function()
                    playNotification()
                    local successDialog = LuaDialog(service or activity)
                    successDialog.setTitle("Update Successful")
                    successDialog.setMessage("Successfully updated to the latest version.\n\nClick OK to restart and apply the update.")
                    successDialog.setButton("OK", function()
                        successDialog.dismiss()
                        
                        Handler(Looper.getMainLooper()).post(Runnable({
                            run = function()
                                pcall(function() if _G.mainDialog then _G.mainDialog.dismiss() _G.mainDialog = nil end end)
                                pcall(function() if _G.mainDlg then _G.mainDlg.dismiss() _G.mainDlg = nil end end)
                                pcall(function() if _G.allDialogBox then _G.allDialogBox.dismiss() _G.allDialogBox = nil end end)
                                pcall(function() if _G.alertDialogBox then _G.alertDialogBox.dismiss() _G.alertDialogBox = nil end end)
                                
                                pcall(function() if _G.dismissAllDialogs then _G.dismissAllDialogs() end end)
                                pcall(function() if _G.dismissAll then _G.dismissAll() end end)
                                pcall(function() if _G.dismiss then _G.dismiss() end end)
                                pcall(function() if dismissAllDialogs then dismissAllDialogs() end end)
                                pcall(function() if dismissAll then dismissAll() end end)

                                pcall(function()
                                    if activity then
                                        activity.finish()
                                    end
                                end)
                            end
                        }))
                        
                        Handler(Looper.getMainLooper()).postDelayed(Runnable({
                            run = function()
                                prefs.edit().putString("lastShownVersion", "").apply()
                                local pluginFile = io.open(PLUGIN_PATH, "r")
                                if pluginFile then
                                    pluginFile:close()
                                    local func, err = loadfile(PLUGIN_PATH)
                                    if func then
                                        pcall(func)
                                    else
                                        Toast.makeText(service or activity, "Error reloading plugin: " .. tostring(err), Toast.LENGTH_SHORT).show()
                                    end
                                end
                            end
                        }), 2000)
                    end)
                    successDialog.show()
                end
            }))
            return
        else
            updateInProgress = false
            showUpdateErrorDialog("Update Failed", "Update failed. Please try again.")
        end
    end
    
    local updateThread = Thread(Runnable{
        run = updateProcess
    })
    updateThread.start()
end

local function checkUpdate()
    if updateInProgress then
        return
    end
    
    local timestamp = tostring(System.currentTimeMillis())
    Http.get(VERSION_URL .. "?t=" .. timestamp, function(code, response)
        if code == 200 and response then
            local onlineVersion = trim(response)
            if onlineVersion ~= CURRENT_VERSION then
                Http.get(UPDATE_CODE_URL .. "?t=" .. timestamp, function(code2, mainCode)
                    if code2 == 200 and mainCode and trim(mainCode) ~= "" then
                        Handler(Looper.getMainLooper()).post(Runnable({
                            run = function()
                                playNotification()
                                local updateAlertDlg = LuaDialog(service or activity)
                                updateAlertDlg.setTitle("Update Available!")
                                updateAlertDlg.setMessage("A new version (" .. onlineVersion .. ") is available.\nCurrent version: " .. CURRENT_VERSION .. "\n\nWould you like to update now?")
                                updateAlertDlg.setButton("Update Now", function()
                                    updateAlertDlg.dismiss()
                                    Toast.makeText(service or activity, "Downloading update...", Toast.LENGTH_SHORT).show()
                                    performUpdate(mainCode, onlineVersion)
                                end)
                                updateAlertDlg.setButton2("Later", function()
                                    updateAlertDlg.dismiss()
                                end)
                                updateAlertDlg.show()
                            end
                        }))
                    end
                end)
            else
                checkAndShowNewFeatures()
            end
        else
            checkAndShowNewFeatures()
        end
    end)
end

Handler(Looper.getMainLooper()).postDelayed(Runnable({
    run = function()
        checkUpdate()
    end
}), 3000)