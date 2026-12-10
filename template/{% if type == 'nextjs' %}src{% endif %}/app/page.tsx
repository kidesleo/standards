import type { ReactNode } from "react";

import { projectName } from "./project.ts";

export default function Home(): ReactNode {
  return (
    <main className="mx-auto max-w-2xl p-8">
      <h1 className="text-2xl font-semibold">{projectName}</h1>
    </main>
  );
}
