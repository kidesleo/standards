import { render, screen } from "@testing-library/react";
import { describe, expect, it } from "vitest";

import Home from "./page.tsx";
import { projectName } from "./project.ts";

describe("Home", () => {
  it("shows the project name", () => {
    render(<Home />);
    expect(screen.getByRole("heading", { level: 1 }).textContent).toBe(
      projectName,
    );
  });
});
