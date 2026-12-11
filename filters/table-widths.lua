-- Pandoc fixes each pipe-table column width from the dashes in its
-- separator row. A column given only a few dashes ("Risk", "Step") ends up
-- so narrow that short words wrap onto two lines. For tables with such a
-- column, drop the widths and let the browser size columns from content.
local MIN_WIDTH = 0.12

function Table(tbl)
  for i, spec in ipairs(tbl.colspecs) do
    local w = spec[2]
    if type(w) == "number" and w < MIN_WIDTH then
      for j, s in ipairs(tbl.colspecs) do
        tbl.colspecs[j] = { s[1], pandoc.ColWidthDefault }
      end
      break
    end
  end

  return tbl
end
