export type Role = "admin" | "lecturer" | "leader" | "member";
export type TaskStatus = "NOT_STARTED" | "OPEN_FOR_CLAIM" | "ASSIGNED" | "IN_PROGRESS" | "SUBMITTED" | "IN_REVIEW" | "REVISION_REQUIRED" | "APPROVED" | "COMPLETED" | "BLOCKED";
export type DemoUser = { id: string; name: string; email: string; role: Role; initials: string; color: string; group?: string; password?: string; nimNip?: string; nidn?: string; nimNipLocked?: boolean; nidnLocked?: boolean; avatarUrl?: string };
export type MainTask = { id: string; title: string; description: string; dueDate: string; internalCutoff: string; status: string; planStatus: string; format: string[]; group: string; finalSubmissions?: Submission[]; finalStatus?: "NOT_SUBMITTED" | "SUBMITTED" | "IN_REVIEW" | "REVISION_REQUIRED" | "APPROVED"; finalRevisionReason?: string };
export type Submission = { id: string; fileName: string; size: number; type: string; uploadedAt: string; note: string; version: number };
export type Subtask = { id: string; mainTaskId: string; title: string; description: string; assigneeId: string | null; status: TaskStatus; dueDate: string; effort: number; progress: number; priority: "Tinggi" | "Sedang" | "Rendah"; format: string[]; submissions: Submission[]; revisionReason?: string; takeoverOpen?: boolean };
export type Milestone = { id: string; title: string; date: string; source: string; description: string };
export type Notification = { id: string; title: string; message: string; date: string; read: boolean; href?: string };
export type Activity = { id: string; actor: string; action: string; target: string; date: string; type: "task" | "review" | "upload" | "system" };
export type Takeover = { id: string; subtaskId: string; fromId: string; volunteerId: string; reason: string; status: "PENDING" | "APPROVED" | "REJECTED" };
export const users: DemoUser[] = [
 {id:"u-admin",name:"System Administrator",email:"admin@demo.academic",role:"admin",initials:"SA",color:"#7C6BDA"},
 {id:"u-lecturer",name:"Dr. Nadia Prameswari, M.Kom.",email:"dosen@demo.academic",role:"lecturer",initials:"NP",color:"#147D72",group:"Sistem Informasi · Kelompok 01"},
 {id:"u-leader",name:"Raka Pratama",email:"ketua@demo.academic",role:"leader",initials:"RP",color:"#315FCB",group:"Sistem Informasi · Kelompok 01"},
 {id:"u-member1",name:"Alya Putri",email:"alya@demo.academic",role:"member",initials:"AP",color:"#C17A3D",group:"Sistem Informasi · Kelompok 01"},
 {id:"u-member2",name:"Dimas Saputra",email:"dimas@demo.academic",role:"member",initials:"DS",color:"#8D6BC5",group:"Sistem Informasi · Kelompok 01"},
 {id:"u-member3",name:"Nadia Anindya",email:"nadia@demo.academic",role:"member",initials:"NA",color:"#B35B76",group:"Sistem Informasi · Kelompok 01"}
];
export const initialMainTasks: MainTask[] = [
 {id:"mt-001",title:"Penyusunan Proposal Proyek",description:"Menyusun proposal proyek sistem informasi, mulai dari identifikasi masalah hingga rancangan solusi.",dueDate:"2027-01-18",internalCutoff:"2027-01-15",status:"IN_PROGRESS",planStatus:"APPROVED",format:["pdf","docx"],group:"Sistem Informasi · Kelompok 01"},
 {id:"mt-002",title:"Analisis Kebutuhan Sistem",description:"Mengumpulkan kebutuhan pengguna, menyusun use case, dan memvalidasi ruang lingkup sistem.",dueDate:"2027-02-05",internalCutoff:"2027-02-02",status:"PLAN_PENDING_REVIEW",planStatus:"PENDING_REVIEW",format:["pdf","docx","xlsx"],group:"Sistem Informasi · Kelompok 01"},
 {id:"mt-003",title:"Prototype & Evaluasi",description:"Membangun prototype interaktif serta mengevaluasi usability berdasarkan skenario pengujian.",dueDate:"2027-03-12",internalCutoff:"2027-03-09",status:"PUBLISHED",planStatus:"DRAFT",format:["pdf","fig","png"],group:"Sistem Informasi · Kelompok 01"}
];
export const initialSubtasks: Subtask[] = [
 {id:"st-001",mainTaskId:"mt-001",title:"Identifikasi masalah & latar belakang",description:"Merumuskan masalah utama berdasarkan observasi dan studi pendahuluan.",assigneeId:"u-member1",status:"APPROVED",dueDate:"2027-01-04",effort:7,progress:100,priority:"Tinggi",format:["docx","pdf"],submissions:[{id:"sb-001",fileName:"identifikasi-masalah-v2.docx",size:245000,type:"application/vnd.openxmlformats-officedocument.wordprocessingml.document",uploadedAt:"2026-12-18T10:30:00+07:00",note:"Sudah diperbarui sesuai masukan ketua.",version:2}]},
 {id:"st-002",mainTaskId:"mt-001",title:"Studi literatur",description:"Mengumpulkan minimal 10 sumber primer dan menyusun matriks literatur.",assigneeId:"u-member2",status:"IN_PROGRESS",dueDate:"2027-01-06",effort:10,progress:65,priority:"Tinggi",format:["xlsx","pdf"],submissions:[]},
 {id:"st-003",mainTaskId:"mt-001",title:"Analisis proses bisnis",description:"Membuat alur proses saat ini dan usulan perbaikan proses.",assigneeId:"u-leader",status:"SUBMITTED",dueDate:"2027-01-08",effort:8,progress:100,priority:"Sedang",format:["pdf","png"],submissions:[{id:"sb-002",fileName:"analisis-proses-bisnis.pdf",size:1510000,type:"application/pdf",uploadedAt:"2026-12-19T14:00:00+07:00",note:"Mohon ditinjau.",version:1}]},
 {id:"st-004",mainTaskId:"mt-001",title:"Penyusunan rumusan tujuan",description:"Menyusun tujuan dan manfaat proyek berdasarkan masalah teridentifikasi.",assigneeId:"u-member3",status:"REVISION_REQUIRED",dueDate:"2027-01-09",effort:5,progress:75,priority:"Sedang",format:["docx","pdf"],submissions:[{id:"sb-003",fileName:"tujuan-proyek-v1.pdf",size:680000,type:"application/pdf",uploadedAt:"2026-12-17T09:10:00+07:00",note:"Draft awal.",version:1}],revisionReason:"Selaraskan tujuan khusus dengan rumusan masalah nomor 2 dan tambahkan indikator keberhasilan."},
 {id:"st-005",mainTaskId:"mt-001",title:"Penyusunan timeline & metodologi",description:"Merancang metodologi pengerjaan dan jadwal milestone proyek.",assigneeId:"u-member2",status:"OPEN_FOR_CLAIM",dueDate:"2027-01-11",effort:6,progress:0,priority:"Rendah",format:["xlsx","pdf"],submissions:[]},
 {id:"st-006",mainTaskId:"mt-002",title:"Wawancara stakeholder",description:"Melakukan wawancara dan merangkum kebutuhan utama stakeholder.",assigneeId:"u-member1",status:"IN_PROGRESS",dueDate:"2027-01-25",effort:8,progress:40,priority:"Tinggi",format:["docx","pdf","mp3"],submissions:[]},
 {id:"st-007",mainTaskId:"mt-002",title:"Dokumentasi kebutuhan fungsional",description:"Mendokumentasikan kebutuhan fungsional dan non-fungsional.",assigneeId:null,status:"OPEN_FOR_CLAIM",dueDate:"2027-01-28",effort:8,progress:0,priority:"Sedang",format:["docx","pdf"],submissions:[]},
 {id:"st-008",mainTaskId:"mt-002",title:"Penyusunan use case diagram",description:"Menyusun diagram use case berdasarkan kebutuhan tervalidasi.",assigneeId:"u-member3",status:"NOT_STARTED",dueDate:"2027-01-30",effort:5,progress:0,priority:"Rendah",format:["png","jpg","pdf"],submissions:[],takeoverOpen:true}
];
export const initialMilestones: Milestone[] = [
 {id:"ms-001",title:"Pengumpulan Proposal Tahap 1",date:"2027-01-18",source:"Kalender Akademik Fakultas",description:"Pengumpulan dokumen proposal awal."},
 {id:"ms-002",title:"Review Proposal Tahap 2",date:"2027-02-05",source:"Arahan Dosen Pembimbing",description:"Review kelengkapan analisis kebutuhan."},
 {id:"ms-003",title:"Presentasi Prototype",date:"2027-03-12",source:"Jadwal Mata Kuliah",description:"Presentasi prototype dan hasil evaluasi."}
];
export const initialNotifications: Notification[] = [
 {id:"n-001",title:"Submission menunggu review",message:"Analisis proses bisnis telah dikirim oleh Raka.",date:"2026-12-19T14:00:00+07:00",read:false,href:"submissions"},
 {id:"n-002",title:"Revisi diperlukan",message:"Rumusan tujuan perlu diselaraskan dengan rumusan masalah.",date:"2026-12-18T11:20:00+07:00",read:false,href:"tasks"},
 {id:"n-003",title:"Tugas baru tersedia",message:"Penyusunan timeline & metodologi terbuka untuk diklaim.",date:"2026-12-17T09:00:00+07:00",read:true,href:"tasks"}
];
export const initialActivities: Activity[] = [
 {id:"a-001",actor:"Raka Pratama",action:"mengirim submission",target:"Analisis proses bisnis",date:"2026-12-19T14:00:00+07:00",type:"upload"},
 {id:"a-002",actor:"Dr. Nadia Prameswari",action:"menyetujui rencana",target:"Penyusunan Proposal Proyek",date:"2026-12-18T16:12:00+07:00",type:"review"},
 {id:"a-003",actor:"Ketua Kelompok",action:"meminta revisi",target:"Rumusan tujuan",date:"2026-12-18T11:20:00+07:00",type:"review"},
 {id:"a-004",actor:"Alya Putri",action:"memperbarui progres menjadi 40%",target:"Wawancara stakeholder",date:"2026-12-17T15:45:00+07:00",type:"task"}
];
export const initialTakeovers: Takeover[] = [{id:"to-001",subtaskId:"st-008",fromId:"u-member3",volunteerId:"u-member2",reason:"Saya sudah menyelesaikan studi literatur lebih cepat dan memiliki kapasitas untuk membantu bagian diagram.",status:"PENDING"}];
export const roleLabel: Record<Role,string> = {admin:"Administrator",lecturer:"Dosen Pembimbing",leader:"Ketua Kelompok",member:"Anggota Kelompok"};
export const statusLabel: Record<TaskStatus,string> = {NOT_STARTED:"Belum dimulai",OPEN_FOR_CLAIM:"Terbuka",ASSIGNED:"Ditugaskan",IN_PROGRESS:"Dikerjakan",SUBMITTED:"Dikirim",IN_REVIEW:"Ditinjau",REVISION_REQUIRED:"Perlu revisi",APPROVED:"Disetujui",COMPLETED:"Selesai",BLOCKED:"Terhambat"};
