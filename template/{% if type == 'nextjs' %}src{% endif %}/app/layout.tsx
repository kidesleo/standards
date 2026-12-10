import "./globals.css";

import type { Metadata } from "next";
import type { ReactNode } from "react";

import { projectName } from "./project.ts";

export const metadata: Metadata = {
  title: projectName,
};

export default function RootLayout({
  children,
}: Readonly<{ children: ReactNode }>): ReactNode {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
