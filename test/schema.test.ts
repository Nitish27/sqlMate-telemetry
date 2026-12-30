import { getTableColumns } from "drizzle-orm";
import { describe, expect, it } from "vitest";

import { downloadClicks, downloadLeads, installations } from "../src/db/schema";

describe("schema", () => {
  it("has no column for IP addresses or anything derived from them", () => {
    for (const table of [installations, downloadClicks, downloadLeads]) {
      const columns = Object.values(getTableColumns(table)).map((column) => column.name);
      expect(columns.filter((name) => /(^|_)ip(_|$)/.test(name))).toEqual([]);
    }
  });
});
