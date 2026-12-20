import { NextResponse } from "next/server";
export async function GET() {
 return NextResponse.json({status:"ok",app:"academic-workspace",mode:process.env.NEXT_PUBLIC_SUPABASE_URL?"supabase-configured":"demo",timestamp:new Date().toISOString()});
}
