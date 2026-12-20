"use client";
import { useEffect, useState } from "react";
import { Activity, DemoUser, initialActivities, initialMainTasks, initialMilestones, initialNotifications, initialSubtasks, initialTakeovers, MainTask, Milestone, Notification, Subtask, Takeover, users } from "./demo-data";

type Store = { mainTasks: MainTask[]; subtasks: Subtask[]; milestones: Milestone[]; notifications: Notification[]; activities: Activity[]; takeovers: Takeover[]; extraUsers: DemoUser[]; updatedUsers: DemoUser[]; deletedUserIds: string[]; groups: string[] };
const seed: Store = { mainTasks: initialMainTasks, subtasks: initialSubtasks, milestones: initialMilestones, notifications: initialNotifications, activities: initialActivities, takeovers: initialTakeovers, extraUsers: [], updatedUsers: [], deletedUserIds: [], groups: ["Sistem Informasi · Kelompok 01"] };
const KEY = "academic-workspace-demo-v1";
export function useWorkspace() {
 const [data,setData] = useState<Store>(seed);
 const [ready,setReady] = useState(false);
 useEffect(()=>{ try { const raw=localStorage.getItem(KEY); if(raw) { const parsed=JSON.parse(raw); setData({...seed,...parsed,groups:parsed.groups||seed.groups,updatedUsers:parsed.updatedUsers||[],deletedUserIds:parsed.deletedUserIds||[]}); } } catch { localStorage.removeItem(KEY); } setReady(true); },[]);
 useEffect(()=>{ if(ready) localStorage.setItem(KEY,JSON.stringify(data)); },[data,ready]);
 const addActivity=(actor:string,action:string,target:string,type:Activity["type"]="system")=>setData(d=>({...d,activities:[{id:crypto.randomUUID(),actor,action,target,date:new Date().toISOString(),type},...d.activities]}));
 const notify=(title:string,message:string,href?:string)=>setData(d=>({...d,notifications:[{id:crypto.randomUUID(),title,message,date:new Date().toISOString(),read:false,href},...d.notifications]}));
 const patchSubtask=(id:string,patch:Partial<Subtask>,actor:string,action:string)=>setData(d=>{const target=d.subtasks.find(x=>x.id===id)?.title||id;return {...d,subtasks:d.subtasks.map(x=>x.id===id?{...x,...patch}:x),activities:[{id:crypto.randomUUID(),actor,action,target,date:new Date().toISOString(),type:"task"},...d.activities]};});
 const reset=()=>{localStorage.removeItem(KEY);setData(seed);};
 return {data,setData,ready,patchSubtask,addActivity,notify,reset,allUsers:[...users.filter(u=>!data.deletedUserIds.includes(u.id)).map(u=>data.updatedUsers.find(v=>v.id===u.id)||u),...data.extraUsers.filter(u=>!data.deletedUserIds.includes(u.id))]};
}
