import { render, screen } from "@testing-library/react";
import Home from "@/app/page";
import {describe,it,expect} from "vitest";

describe("Seller home page", () => {
  it("renders the main content and heading", () => {
    render(<Home />);

    expect(screen.getByRole("main")).toBeInTheDocument();
    expect(
      screen.getByRole("heading", {
        name: "Nexarch Clean Architecture",
      }),
    ).toBeInTheDocument();
  });
});
