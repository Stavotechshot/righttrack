import { AlertTriangle, FileCode2, FolderX } from "lucide-react";

const MISSING_PATHS = [
  { path: "src/", detail: "React components, screens, utilities, and entry files" },
  { path: "public/", detail: "Brand logos, anatomy maps, manifest, and MediaPipe pose assets" },
  { path: "scripts/prepare-public.mjs", detail: "Build asset preparation script referenced by package.json" },
];

const PRESENT_FILES = [
  "index.html",
  "package.json",
  "tsconfig.json",
  "vite.config.js",
  "netlify.toml",
  "license-setup.sql",
  "owner-dashboard-setup.sql",
  "README.md",
  "MVP-RELEASE-AUDIT.md",
  "TESTING-RELEASE.md",
  "RESUME-HERE.md",
  "REFERENCE-FEATURES.md",
  "CAMERA-TRACKER.md",
  "LICENSE-ACCESS-PLAN.md",
];

export default function App() {
  return (
    <div className="min-h-screen w-full bg-[#10191b] px-4 py-12 text-white flex items-center justify-center">
      <main className="w-full max-w-xl rounded-2xl border border-white/10 bg-[#172124] p-7 sm:p-9 shadow-2xl">
        <div className="flex items-center gap-3 mb-7">
          <div className="h-10 w-10 rounded-xl bg-[#0e1517] border border-white/10 flex items-center justify-center">
            <span className="text-xl font-black tracking-tight text-[#BEF264] leading-none">
              R
            </span>
          </div>
          <span className="text-lg font-extrabold tracking-wide text-white">
            RIGHTTRACK
          </span>
        </div>

        <p className="text-[11px] font-bold uppercase tracking-[0.14em] text-[#BEF264] mb-2">
          Import Status
        </p>

        <h1 className="text-2xl sm:text-3xl font-bold tracking-tight text-white mb-3">
          Source files missing from repository
        </h1>

        <p className="text-sm leading-relaxed text-white/70 mb-6">
          The imported GitHub repository{" "}
          <code className="rounded bg-black/30 px-1.5 py-0.5 text-white/90">
            Stavotechshot/righttrack
          </code>{" "}
          only contained root-level configuration, SQL, and documentation files.
          The application source folders were not included in the import.
        </p>

        <section className="rounded-xl border border-amber-400/20 bg-amber-400/5 p-4 mb-5">
          <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wider text-amber-300 mb-3">
            <FolderX className="h-4 w-4 shrink-0" />
            Missing from import
          </div>
          <ul className="space-y-2.5 text-sm">
            {MISSING_PATHS.map((item) => (
              <li key={item.path} className="flex flex-col">
                <code className="font-mono text-[13px] font-semibold text-white">
                  {item.path}
                </code>
                <span className="text-xs text-white/60">{item.detail}</span>
              </li>
            ))}
          </ul>
        </section>

        <section className="rounded-xl border border-white/10 bg-black/20 p-4 mb-6">
          <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wider text-white/70 mb-3">
            <FileCode2 className="h-4 w-4 shrink-0 text-[#BEF264]" />
            Files found in repository
          </div>
          <div className="flex flex-wrap gap-1.5">
            {PRESENT_FILES.map((file) => (
              <code
                key={file}
                className="rounded border border-white/10 bg-[#10191b] px-2 py-0.5 text-[11px] text-white/75"
              >
                {file}
              </code>
            ))}
          </div>
        </section>

        <div className="flex items-start gap-3 rounded-xl border border-[#BEF264]/25 bg-[#BEF264]/10 p-4 text-sm text-white/85">
          <AlertTriangle className="h-4 w-4 mt-0.5 shrink-0 text-[#BEF264]" />
          <div>
            <p className="font-semibold text-white mb-1">Next steps</p>
            <p className="text-xs leading-relaxed text-white/75">
              Push the missing <code className="text-white/90">src/</code>,{" "}
              <code className="text-white/90">public/</code>, and{" "}
              <code className="text-white/90">scripts/</code> directories to{" "}
              <code className="text-white/90">Stavotechshot/righttrack</code>{" "}
              and re-import, or ask to rebuild RIGHTTRACK from the documentation
              and SQL schemas included in this repository.
            </p>
          </div>
        </div>
      </main>
    </div>
  );
}
