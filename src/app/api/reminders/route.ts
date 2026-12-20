import { NextRequest, NextResponse } from "next/server";
/** Fail-closed reminder scheduler hook. Wire Supabase queries and an email provider before enabling. */
export async function POST(req: NextRequest) {
 const secret = process.env.CRON_SECRET;
 if (!secret) return NextResponse.json({error:"Reminder scheduler is not configured."},{status:503});
 if (req.headers.get("authorization") !== `Bearer ${secret}`) return NextResponse.json({error:"Unauthorized"},{status:401});
 return NextResponse.json({status:"not_configured",message:"Connect database query + email provider before enabling scheduled delivery."},{status:501});
}
