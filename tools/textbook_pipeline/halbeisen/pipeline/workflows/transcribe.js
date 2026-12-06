export const meta = {
  name: 'halbeisen-transcribe',
  description: 'Haiku transcribes each page of the Halbeisen book from the page image + text layer; an independent Haiku proofreads it (and checks decorations, except in forcing mode, where a third Haiku does); light mode transcribes only',
  whenToUse: 'Stage 1 of the Halbeisen pipeline. args: {root, pages: [{page, printed, mode}]} or the compact {root, p: [[page, printed, l|f|x]]} (from scripts/hb_worklist.py transcribe)',
  phases: [
    { title: 'Transcribe', detail: 'one Haiku per page: image + text layer -> transcription/pNNN.md', model: 'haiku' },
    { title: 'Proofread', detail: 'independent Haiku compares the transcription with the image and fixes it (modes full and forcing; in full mode it also does the decoration check)', model: 'haiku' },
    { title: 'Decorations', detail: 'forcing mode only: independent Haiku re-checks every decorated symbol against the image', model: 'haiku' },
  ],
}

// args: { root: absolute path of the repository worktree,
//         pages: [{page: int, printed: string, mode: 'full' | 'forcing' | 'light'}]  (plain ints are accepted:
//         then mode = args.mode || 'full' and printed = '') }
// Modes (DECISIONS / RUNBOOK step 1): light = transcribe only (chapters that are only classified); full =
// transcribe + proofread with the decoration check folded in; forcing = transcribe + proofread + separate
// decoration pass (chapters 20 on, where the forcing notation lives). Pages already done for their mode are
// filtered out by hb_worklist.py; each agent also re-checks its own marker.
// Compact args (hb_worklist.py transcribe --compact): pages arrive as `p`: [[page, printed, 'l'|'f'|'x'], ...]
// (l = light, f = full, x = forcing); expanded here in place to the object shape above.
if (args && Array.isArray(args.p) && !args.pages) {
  const MODES = { l: 'light', f: 'full', x: 'forcing' }
  args.pages = args.p.map(([page, printed, m]) => ({ page, printed: printed || '', mode: MODES[m] || m }))
}
if (!args || !args.root || !Array.isArray(args.pages)) throw new Error('args must be {root, pages: [{page, printed, mode}]}')
const HB = `${args.root}/work/halbeisen`
const pad = n => String(n).padStart(3, '0')
const PAGES = args.pages.map(x => typeof x === 'number' ? { page: x, printed: '', mode: args.mode || 'full' } : { printed: '', mode: args.mode || 'full', ...x })
for (const x of PAGES) if (!['full', 'forcing', 'light'].includes(x.mode)) throw new Error(`bad mode ${x.mode} for page ${x.page}`)
const T = p => `${HB}/transcription/p${pad(p)}.md`
const HIRES = p => `${HB}/pages/hires/p${pad(p)}.png`
const IMG = p => `${HB}/pages/p${pad(p)}.png`
const TXT = p => `${HB}/pages/p${pad(p)}.txt`
const RULES = `${HB}/pipeline/TRANSCRIPTION.md`

const CONTEXT = `Context: this is a private, local working file for the book owner's Lean formalization of Halbeisen's *Combinatorial Set Theory* (3rd ed.). Transcriptions are git-ignored working notes that replace the page image as the input for later stages; they are never published. They must therefore be complete and exact.
Work efficiently: no plan or task list; batch independent reads into ONE message (several Read calls in parallel).`

// One image per pass: the 300 dpi render (shown at about 1568 px wide). The 150 dpi render is only a fallback.
const IMAGE = p => `the page image ${HIRES(p)} (if that file does not exist, ${IMG(p)} instead; read only one of the two)`

const TRANSCRIBE = x => `${CONTEXT}

Transcribe PDF page ${x.page} (printed page ${x.printed || 'unknown: leave the number out of the header'}) to Markdown + LaTeX.

1. First, in ONE message, read in parallel: ${RULES} (the format, headers and the table of symbols the text layer loses — follow it exactly), ${IMAGE(x.page)}, and the text layer ${TXT(x.page)}. Use the text layer for the wording of the prose; take every formula and every decorated symbol from the image. Do not open ${HB}/pages/page-map.tsv: the printed page number is given above.
2. If ${T(x.page)} already exists and contains the line <!-- transcribed --> or <!-- decorations checked -->, stop and reply "exists".
3. Write the complete transcription to ${T(x.page)} in one Write: first line <!-- pdf page ${pad(x.page)}, printed page ${x.printed || '?'} -->, then every word and formula on the page except running heads, page numbers and footers, then the line <!-- transcribed --> as the last line. Do not summarise, correct the mathematics, or comment.${x.mode === 'light' ? `
This page gets no proofreading pass, so take particular care with the symbols the text layer loses (the forcing relation, which the text layer drops entirely; stars on ⊆* and <*; Fraktur letters; prefix superscripts; exponents of [S]^n).` : ''}

Reply "done" when the file is written.`

const UNCERTAIN_DOC = 'ONLY symbols or words on the page that you could not read with confidence, each as "line N: <what you see> — <the readings you hesitate between>". Empty when everything was legible. Do NOT list typeface remarks, sentences cut off at the page end, marker placement, which image you opened, approximate counts, or anything you checked and found correct.'

const PROOF_SCHEMA = {
  type: 'object',
  properties: {
    file_missing: { type: 'boolean', description: 'true if the transcription file does not exist' },
    corrections: { type: 'array', items: { type: 'string' }, description: 'one short line per fix of the content: "line N: old -> new". Appending marker lines is not a correction: do not list it.' },
    uncertain: { type: 'array', items: { type: 'string' }, description: UNCERTAIN_DOC },
  },
  required: ['file_missing', 'corrections', 'uncertain'],
}

const DECO_CHECK = `the small decorations that change meaning without looking wrong: the forcing relation ⊩ and ⊨ (the text layer drops them entirely), dots/tildes/checks on names, bars, stars on ⊆* and <* and ≤*, Fraktur letters (𝔭, 𝔠, 𝔡, …) written as plain p, c, d, script letters, a prefix superscript {}^{\\omega}\\omega (a set of functions) written as the power \\omega^\\omega, and exponents and subscripts such as the n of [S]^n`

const PROOFREAD = x => `${CONTEXT}

Proofread the transcription ${T(x.page)} of PDF page ${x.page}. Someone else wrote it; find and fix their mistakes.

1. If ${T(x.page)} does not exist, return file_missing = true and nothing else. If it already contains the line <!-- proofread -->${x.mode === 'full' ? ' and ends with <!-- decorations checked -->' : ''}, return file_missing = false with empty lists.
2. In ONE message, read in parallel: ${RULES}, ${IMAGE(x.page)}, and ${T(x.page)}.
3. Compare them line by line: nothing omitted or invented; every formula symbol by symbol (exponents of [S]^n, subscripts, primes, ∈ versus ⊆, quantifier ranges); result headers and Related Result numbers exactly as printed; conventions followed.${x.mode === 'full' ? `
4. Decoration check (the section "Decoration check" of the rules): for every decorated symbol of the table in the rules that occurs on the page, find it in the image and in the transcription and compare — ${DECO_CHECK}.` : ''}
${x.mode === 'full' ? '5' : '4'}. Fix errors in place with the Edit tool. Do not rewrite text that is already correct. Then make the file end with the line <!-- proofread -->${x.mode === 'full' ? ' followed by the line <!-- decorations checked -->' : ' (placed before <!-- decorations checked --> if that line is present)'} (keep the <!-- transcribed --> line where it is).

Return the content corrections you made, and in "uncertain" only what the schema allows.`

const DECO_SCHEMA = {
  type: 'object',
  properties: {
    corrections: { type: 'array', items: { type: 'string' }, description: 'each change of content: "line N: old -> new" (not the marker line)' },
    uncertain: { type: 'array', items: { type: 'string' }, description: UNCERTAIN_DOC },
    symbols_checked: { type: 'integer', description: 'roughly how many decorated symbols you compared with the image' },
  },
  required: ['corrections', 'uncertain', 'symbols_checked'],
}

const DECORATIONS = x => `${CONTEXT}

Re-check the small decorations in the transcription ${T(x.page)} of PDF page ${x.page} against the page image. Two earlier passes may have lost ${DECO_CHECK}.

1. If ${T(x.page)} already ends with <!-- decorations checked -->, return empty lists and symbols_checked = 0.
2. In ONE message, read in parallel: the sections "Mathematics: the text layer loses these" and "Decoration check" of ${RULES}, ${IMAGE(x.page)}, and ${T(x.page)}.
3. For every symbol of that table that occurs on the page, find it in the image and in the transcription and compare. Check every ⊩ and ⊨, every accent on a letter, every bar, every star, every Fraktur and script letter, every superscript and subscript.
4. Fix differences in place with the Edit tool; change nothing else. Then append the line <!-- decorations checked --> as the file's last line.

Return the corrections, the symbols you could not read (schema), and how many decorated symbols you checked.`

const run = (prompt, label, phase, schema) => agent(prompt, { label, phase, model: 'haiku', schema })

phase('Transcribe')
const results = await pipeline(PAGES,
  x => run(TRANSCRIBE(x), `transcribe p${x.page}`, 'Transcribe'),
  async (tr, x) => {
    if (x.mode === 'light') return { light: true, transcribe: tr }
    let r = await run(PROOFREAD(x), `proofread p${x.page}`, 'Proofread', PROOF_SCHEMA)
    // A transcriber occasionally declines or fails to write the page: retry the transcription once.
    if (r && r.file_missing) {
      log(`p${x.page}: transcription missing, retrying once`)
      await run(TRANSCRIBE(x), `transcribe-retry p${x.page}`, 'Transcribe')
      r = await run(PROOFREAD(x), `proofread-retry p${x.page}`, 'Proofread', PROOF_SCHEMA)
      if (r) r.retried = true
    }
    return { proofread: r }
  },
  async (r, x) => {
    if (r.light) return { page: x.page, mode: x.mode, failed: !r.transcribe, transcribe: r.transcribe }
    const pr = r.proofread
    if (!pr || pr.file_missing) return { page: x.page, mode: x.mode, failed: true, proofread: pr }
    if (x.mode !== 'forcing') return { page: x.page, mode: x.mode, proofread: pr, failed: false }
    const d = await run(DECORATIONS(x), `decorations p${x.page}`, 'Decorations', DECO_SCHEMA)
    return { page: x.page, mode: x.mode, proofread: pr, decorations: d, failed: !d }
  },
)

const out = PAGES.map((x, i) => results[i] || { page: x.page, mode: x.mode, failed: true })
const unc = r => [...((r.proofread && r.proofread.uncertain) || []), ...((r.decorations && r.decorations.uncertain) || [])]
const failed = out.filter(r => r.failed).map(r => r.page)
if (failed.length) log(`failed pages: ${failed.join(', ')}`)
return {
  pages: PAGES.length,
  by_mode: PAGES.reduce((a, x) => ({ ...a, [x.mode]: (a[x.mode] || 0) + 1 }), {}),
  failed,
  // A light page is "unresolved" only if the transcriber refused; light pages have no uncertainty report.
  uncertain: out.filter(r => !r.failed && unc(r).length).map(r => ({ page: r.page, spots: unc(r) })),
  proofread_corrections: out.reduce((a, r) => a + ((r.proofread && r.proofread.corrections) || []).length, 0),
  decoration_corrections: out.reduce((a, r) => a + ((r.decorations && r.decorations.corrections) || []).length, 0),
  // Only pages where something happened (kept short: the coordinator reads this value).
  corrected_pages: out.filter(r => !r.failed && (((r.proofread && r.proofread.corrections) || []).length ||
    ((r.decorations && r.decorations.corrections) || []).length)).map(r => r.page),
}
