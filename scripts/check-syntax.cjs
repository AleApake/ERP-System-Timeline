const ts = require('typescript');
const fs = require('fs');
const files = [
  'src/app/page.tsx','src/app/layout.tsx','src/lib/demo-data.ts','src/lib/store.ts',
  'src/lib/supabase.ts','src/app/api/health/route.ts','src/app/api/reminders/route.ts','next.config.ts'
];
let failed = false;
for (const file of files) {
  const source = fs.readFileSync(file, 'utf8');
  const result = ts.transpileModule(source, { reportDiagnostics: true, compilerOptions: {
    jsx: ts.JsxEmit.ReactJSX, target: ts.ScriptTarget.ES2022, module: ts.ModuleKind.ESNext
  }});
  const diagnostics = result.diagnostics || [];
  if (diagnostics.length) {
    failed = true;
    console.error(`\n${file}`);
    for (const d of diagnostics) console.error(ts.flattenDiagnosticMessageText(d.messageText, ' '));
  } else console.log(`OK ${file}`);
}
process.exit(failed ? 1 : 0);
