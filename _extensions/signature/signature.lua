return {
  ['signature'] = function(args, kwargs, meta)
    local label = pandoc.utils.stringify(kwargs["label"] or "Signature")
    -- HTML output: styled line
    if quarto.doc.isFormat("html") then
      local html = string.format(
        '<div style="margin-top:1em;margin-bottom:1em;">' ..
        '<label style="display:block;font-weight:bold;">%s:</label>' ..
        '<span style="display:inline-block;border-bottom:1px solid #000;width:300px;height:1.5em;"></span>' ..
        '</div>', label
      )
      return pandoc.RawBlock("html", html)
    -- LaTeX/PDF output: using rule for signature line
    elseif quarto.doc.isFormat("pdf") then
      local latex = string.format(
        "\\noindent\\textbf{%s:}\\\\\\rule{8cm}{0.4pt}\\\\[1em]", label
      )
      return pandoc.RawBlock("tex", latex)
    -- Fallback (Word etc.)
    else
      local content = string.format("%s: ___________________________", label)
      return pandoc.Para{pandoc.Str(content)}
    end
  end
}
