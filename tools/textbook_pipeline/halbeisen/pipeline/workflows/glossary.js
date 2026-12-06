export const meta = {
  name: 'halbeisen-glossary',
  description: 'Haiku writes the Lean glossary (definitions, typed named objects, Mathlib bridges) for one chapter of the Halbeisen book plus a plain-English doc; Opus reviews and corrects it. A large chapter is written in parts, one after the other, each with its own writer and review',
  whenToUse: 'Stage 3 of the Halbeisen pipeline, after the chapter items are merged. args from scripts/hb_worklist.py glossary --chapter N (or --basic); a chapter with more than 35 definition ids comes with a "parts" list (split glossary, DECISIONS F2)',
  phases: [
    { title: 'Glossary', detail: 'one Haiku writes Glossary/ChNN.lean (or Glossary/ChNN/PartK.lean) and glossary/chNN[.partK].md', model: 'haiku' },
    { title: 'Review', detail: 'Opus checks every entry against the book and DECISIONS, fixes, logs decisions', model: 'opus' },
  ],
}

// args: { root, chapter: int | 'basic', title: string,
//         deps: [glossary module names to import, e.g. 'Halbeisen.Glossary.Basic', 'Halbeisen.Glossary.Ch09'],
//         def_ids: [ids of IN_SCOPE definition/notation items of the chapter],
//         pages: [PDF page indices to consult],
//         parts (optional, split glossary only): [{k, title, first, last, def_ids, pages, done}] in page order }
// Without "parts" (or with fewer than two) the workflow is the single-file glossary stage, unchanged.
// With "parts": part k is written to Halbeisen/Glossary/ChNN/PartK.lean (module Halbeisen.Glossary.ChNN.PartK, which
// imports args.deps and parts 1..k-1), doc glossary/chNN.partK.md, dropped list glossary/chNN.partK.dropped.json,
// status status/glossary/chNN.partK[.review].json; one Haiku writer and one Opus review per part, parts in order;
// a part marked done is skipped; the run stops at the first part whose review does not end with a building file.
// The coordinator then runs scripts/hb_glossary.py combine (chNN.md, chNN.dropped.json) and scripts/hb_wire.py
// (the umbrella Halbeisen/Glossary/ChNN.lean importing the parts).
// Short summaries for the coordinator (full objects are in status/glossary/*.json and the review's decision_log).
const briefG = g => g && ({ entries: g.entries, kinds: g.kinds, builds: g.builds, unproved_bridges: (g.unproved_bridges || []).length, missing_defs: g.missing_defs || [], dropped_conditions: (g.dropped_conditions || []).length })
const briefR = r => r && ({ verdict: r.verdict, builds: r.builds, changes: (r.changes || []).map(c => String(c).slice(0, 260)), open_questions: (r.open_questions || []).map(c => String(c).slice(0, 300)) })

if (!args || !args.root || args.chapter === undefined || !Array.isArray(args.deps)) throw new Error('args must be {root, chapter, title, deps, def_ids, pages}')
const HB = `${args.root}/work/halbeisen`
const LT = `${args.root}/lean/Textbooks`
const basic = args.chapter === 'basic'
const NN = basic ? null : String(args.chapter).padStart(2, '0')
const MOD = basic ? 'Halbeisen.Glossary.Basic' : `Halbeisen.Glossary.Ch${NN}`
const FILE = basic ? `${LT}/Halbeisen/Glossary/Basic.lean` : `${LT}/Halbeisen/Glossary/Ch${NN}.lean`
const SUBDIR = basic ? null : `${LT}/Halbeisen/Glossary/Ch${NN}/`
const DOC = basic ? `${HB}/glossary/basic.md` : `${HB}/glossary/ch${NN}.md`
// Machine-readable list of book conditions a glossary notion deliberately drops (DECISIONS S7); read by
// hb_worklist.py and embedded in every translator and comparator prompt of this and later chapters.
const DROPPED = basic ? `${HB}/glossary/basic.dropped.json` : `${HB}/glossary/ch${NN}.dropped.json`
const OVERLAP = f => `cd ${HB} && python3 scripts/hb_overlap.py ${f}`
const STATUS = basic ? `${HB}/status/glossary/basic` : `${HB}/status/glossary/ch${NN}`
const ITEMS = basic ? null : `${HB}/items/ch${NN}.json`
const pad = n => String(n).padStart(3, '0')
const CHECK = f => `cd ${HB} && scripts/check.sh ${f}`
const PARTS = !basic && Array.isArray(args.parts) && args.parts.length > 1 ? args.parts : null

// One writing target: the whole chapter (single-file glossary, the original stage) or one part of a split glossary.
function target(part) {
  if (!part) return { part: null, MOD, FILE, DOC, DROPPED, STATUS, deps: args.deps, def_ids: args.def_ids || [], pages: args.pages || [] }
  const earlier = PARTS.filter(p => p.k < part.k)
  return {
    part, earlier,
    later: PARTS.filter(p => p.k > part.k),
    MOD: `Halbeisen.Glossary.Ch${NN}.Part${part.k}`,
    FILE: `${LT}/Halbeisen/Glossary/Ch${NN}/Part${part.k}.lean`,
    DOC: `${HB}/glossary/ch${NN}.part${part.k}.md`,
    DROPPED: `${HB}/glossary/ch${NN}.part${part.k}.dropped.json`,
    STATUS: `${HB}/status/glossary/ch${NN}.part${part.k}`,
    deps: args.deps.concat(earlier.map(p => `Halbeisen.Glossary.Ch${NN}.Part${p.k}`)),
    def_ids: part.def_ids || [],
    pages: part.pages || [],
  }
}
const pageListOf = T => T.pages.map(p => `${HB}/pages/p${pad(p)}.png`).join(', ')
const labelOf = T => `${basic ? 'basic' : 'ch' + args.chapter}${T.part ? '.part' + T.part.k : ''}`

const CONTEXT = `Context: you are working on a Lean 4 + Mathlib formalization of Halbeisen's *Combinatorial Set Theory* (3rd ed.), in the book owner's repository. Files under ${HB} (items, transcriptions, glossary docs) are private working notes; Lean files under ${LT}/Halbeisen will be published, so they never contain the book's text: docstrings paraphrase in your own words.`

const CONVENTIONS = `The book's standing conventions (full rules: section 1 of ${HB}/pipeline/DECISIONS.md, which you must read):
- ω is ℕ; a number n used as a set is Finset.range n / Set.Iio n; r colours are Fin r.
- Members of [S]^n and fin(S) = [S]^{<ω} are Finsets; members of P(ω) and [ω]^ω are Set ℕ. Colourings are TOTAL functions (Finset α → Fin r, Set ℕ → Fin 2); only values on the book's domain matter.
- x ⊆* y is (x \\ y).Finite; f <* g is ∃ n₀, ∀ k ≥ n₀, f k < g k (bridge to Filter.atTop). The book's mad families are infinite.
- Cardinal characteristics are Cardinal.{0}, defined as sInf of cardinalities of witnessing families; 𝔠 = Cardinal.continuum, ℵ₁ = Cardinal.aleph 1.
- Filters on ω are Mathlib Filter ℕ / Ultrafilter ℕ; Mathlib's filter order is reversed (F ≤ G: F has more sets); "free" is F ≤ Filter.cofinite.
- Forcing posets (Chapter 14 on): Preorder, p ≤ q means q is STRONGER; dense = IsCofinal; open = IsUpperSet; the book's poset filter = Mathlib's Order.IsIdeal; antichain = pairwise INCOMPATIBLE (not Mathlib's IsAntichain). Chapter 6 uses the opposite order.
- "Countable" means finite or countably infinite (Set.Countable). Universes: objects on ω in Type; general results universe-polymorphic; MA over posets in Type.`

// Chapter 3 only: the set-level layer (DECISIONS R16-R19) and the level table.
const SETLEVEL = args.chapter === 3 ? `
Chapter 3 has two layers (DECISIONS R16-R19, which you must read in full, and the per-item level table ${HB}/pipeline/ch03-levels.md, which also says for every definition id whether Basic already covers it at type level): statements about pure sets (the ZFC axioms, ordinals as von Neumann sets, omega as a set, classes, class functions, transfinite recursion, TC, foundation, V_alpha, Scott cardinals) are stated on Mathlib's ZFSet.{u} with classes as ZFClass.{u} (= Set ZFSet; the old Class is deprecated), class functions as total ZFSet.{u} → ZFSet.{u}, schemas over arbitrary Lean predicates; cardinality, cardinal and ordinal arithmetic stay on Mathlib Cardinal/Ordinal (R6) and Basic's type-level notions. Provide the bridge lemmas R17 lists so both layers name the same objects. The book's "limit ordinal" includes 0 (Order.IsSuccPrelimit on Ordinal), unlike Mathlib's Order.IsSuccLimit. Never redefine a notion Basic already has; its doc entry then points to the Basic name. The pinned Mathlib sources are also at ${HB}/build/.lake/packages/mathlib/Mathlib (SetTheory/ZFC/ for the set level) if the path above does not exist.` : ''

const PARTNOTE = T => !T.part ? '' : `
This chapter's glossary is SPLIT into ${PARTS.length} parts written one after the other in page order (DECISIONS F2); you write part ${T.part.k} ("${T.part.title}", PDF pages ${T.part.first}-${T.part.last}), module ${T.MOD}. ${T.earlier.length ? `Earlier parts already exist and are reviewed: ${T.earlier.map(p => `part ${p.k} (${LT}/Halbeisen/Glossary/Ch${NN}/Part${p.k}.lean, doc ${HB}/glossary/ch${NN}.part${p.k}.md)`).join('; ')}. Read their docs and files first; import them, reuse their names and never redefine anything they define.` : 'You write the first part.'} ${T.later.length ? `Later parts will cover the ids ${JSON.stringify(T.later.flatMap(p => p.def_ids))}: do not define those, unless one of YOUR entries needs one of them, in which case define it here and list it in concerns as "defined early: <id>" (the later part will then point to your name).` : 'You write the last part.'} The chapter module ${MOD} is generated later as an umbrella importing all parts: never create or edit ${FILE}. Your part file is never split further.`

const TASK = T => `${CONTEXT}

Write the Lean glossary for ${basic ? 'the book\'s standing notation (the set-theoretic notation of Chapter 3 and section 1 of DECISIONS.md, used by every later chapter)' : `Chapter ${args.chapter} ("${args.title}")${T.part ? `, part ${T.part.k} of ${PARTS.length}` : ''}`}. Cheap translator models will state every result of the chapter using ONLY the vocabulary you provide, so it must be faithful to the book, typed, and easy to use. Search the pinned Mathlib sources (${args.root}/lean/.lake/packages/mathlib/Mathlib) with grep for every Mathlib name you use or bridge to; never guess a name.

${CONVENTIONS}${SETLEVEL}${PARTNOTE(T)}

Read first: ${HB}/pipeline/DECISIONS.md (all of sections 1, 2, 4 F2-F6, 6 H1-H6, 7).
${basic ? `Inputs: the notation-setting pages of Chapter 3 (transcriptions ${HB}/transcription/pNNN.md for the pages listed below, and their images).` : `Inputs: ${ITEMS} — the chapter's items. Your entries are the IN_SCOPE definition/notation items ${JSON.stringify(T.def_ids)} (show one with: python3 ${HB}/scripts/hb_items.py show <id>); also read the IN_SCOPE theorem statements to see how the definitions are used and which named objects (section 1 R14) recur.`}
Page images to consult: ${pageListOf(T) || '(none given)'}. The images are the authority when the transcription and the image differ.
Glossaries you build on (reuse their names; never redefine): ${T.deps.length ? T.deps.join(', ') + ` — Lean files under ${LT}/Halbeisen/Glossary/, docs under ${HB}/glossary/` : 'none (import Mathlib only)'}.

For each concept decide one of:
1. mathlib: Mathlib has exactly the book's notion. No new definition; the doc entry gives the Mathlib name. Prefer this whenever honest.
2. variant: Mathlib has a close notion that differs (order direction, an extra clause, partial versus total, a different universe). Define Halbeisen.<Name> faithfully to the book and PROVE a bridge lemma to the Mathlib notion next to it (an iff or equation, named <name>_iff_... or <name>_eq_...).
3. new: no Mathlib counterpart. Define it faithfully in namespace Halbeisen, with the basic API the book itself asserts when introducing it (e.g. that a cardinal characteristic is attained, or bounded by 𝔠 when the book says so right there).
Every named object the book reuses (R14) gets one typed definition (a def with an explicit type, or a type synonym with its instance and a typed map into it). A topology goes on a type synonym, never as an instance on Set ℕ or another existing type. Record at the top of the file and of the doc every convention the chapter's opening paragraphs or section openings fix (notation, which order is used, what "filter" means in this chapter).

Lean rules: the file starts with the header and module docstring of DECISIONS H1 (title "# Halbeisen glossary, ${basic ? 'standing notation' : `Chapter ${args.chapter}${T.part ? `, part ${T.part.k}` : ''}: <topic>`}", the conventions list, and the disclosure paragraph verbatim), then imports (import Mathlib${T.deps.length ? ', ' + T.deps.map(d => 'import ' + d).join(', ') : ''}), then namespace Halbeisen ... end Halbeisen. Plain Lean files: no "module" keyword. Every declaration has a docstring starting "Halbeisen ${basic ? '3' : args.chapter}.D.<slug>." (the item id) and saying mathlib/variant/new. Docstrings obey DECISIONS H5 (the audit scans comments: no banned word, no line starting with the word "axiom"). No sorry, no axiom: a bridge lemma you cannot prove is left out and reported in "unproved_bridges". Universe-polymorphic where the book speaks of arbitrary sets. ${T.part ? 'Keep this part in the one file above (do not split it); if it grows beyond about 800 lines, say so in concerns.' : `If the file would exceed about 600 lines, split it into ${basic ? 'several files under Halbeisen/Glossary/Basic/' : `${SUBDIR}<Topic>.lean`} imported by ${MOD}.`}

Outputs (write only these):
A. ${T.FILE}${basic || T.part ? '' : ` (and ${SUBDIR}*.lean if split)`}. Compile with: ${CHECK(T.FILE)}${T.part ? '' : ' (and each split file)'}. It must print CHECK OK (no errors, no warnings). Never run lake build or lake update.
B. ${T.DOC}: for the translator and for a blind back-translator who never sees the book. Start with "## Conventions" (bullets), then "## Named objects" (table: book symbol | Lean name | Lean type), then "## Summary" (table: term | item id | Lean name | mathlib/variant/new), then one entry per concept in book order:
   ### <term> (<item id>)
   - Book: the definition in ordinary mathematical notation, paraphrased faithfully (LaTeX allowed).
   - Lean: \`name\` (signature) — mathlib / variant / new.
   - Reads as: the Lean definition rendered back into plain mathematics, precise enough to check against the Book line without reading Lean.
   - Bridge: the bridge lemma's name and statement in words (variants).
   - Notes: judgement calls.${T.part ? `
   Use exactly these level-2 headings ("## Conventions", "## Named objects", "## Summary", then "## Entries" before the entries) and the two table headers above verbatim: scripts/hb_glossary.py merges the parts' docs into ${DOC} by heading.` : ''}
C. ${T.DROPPED}: the JSON object {"chapter": "${basic ? 'basic' : 'ch' + NN}"${T.part ? `, "part": ${T.part.k}` : ''}, "notions": [{"notion", "lean", "dropped", "restore"}]} listing EVERY notion whose Lean definition deliberately omits or weakens a condition that the book's definition carries (for example a predicate "homogeneous" without the book's "infinite", because the book also applies the word to finite sets): notion = the book's word, lean = the Lean name, dropped = the condition left out, restore = how a statement restores it wherever the book relies on it (which hypothesis or conclusion to add, and when not to). Write {"chapter": ..., "notions": []} if there is none. Also mention each such notion in the doc's Conventions.
D. ${T.STATUS}.json: the same object you return.
Copyright check: run \`${OVERLAP(T.FILE)}\`${T.part ? '' : ' (and on each split file)'}; it must print OVERLAP OK — reword any docstring or comment it reports (it prints only file, line and run length).

If ${T.FILE} and ${T.STATUS}.json already exist and the compile check prints CHECK OK, return the contents of ${T.STATUS}.json without redoing anything.`

const SCHEMA = {
  type: 'object',
  properties: {
    entries: { type: 'integer', description: 'number of glossary entries (concepts) covered' },
    kinds: { type: 'object', properties: { mathlib: { type: 'integer' }, variant: { type: 'integer' }, new: { type: 'integer' } }, required: ['mathlib', 'variant', 'new'] },
    named_objects: { type: 'array', items: { type: 'string' }, description: '"book symbol -> Lean name : type"' },
    files: { type: 'array', items: { type: 'string' } },
    builds: { type: 'boolean', description: 'true iff every file prints CHECK OK' },
    unproved_bridges: { type: 'array', items: { type: 'string' } },
    missing_defs: { type: 'array', items: { type: 'string' }, description: 'def ids you could not cover, with reason' },
    concerns: { type: 'array', items: { type: 'string' }, description: 'judgement calls and ambiguities the reviewer should look at' },
    dropped_conditions: { type: 'array', items: { type: 'string' }, description: '"notion: condition dropped", one per entry of the dropped-conditions file' },
  },
  required: ['entries', 'kinds', 'named_objects', 'files', 'builds', 'unproved_bridges', 'missing_defs', 'concerns', 'dropped_conditions'],
}

const REVIEW = (T, g) => `${CONTEXT}

You are the glossary gate for ${basic ? 'the standing notation' : `Chapter ${args.chapter} ("${args.title}")${T.part ? `, part ${T.part.k} of ${PARTS.length} ("${T.part.title}", PDF pages ${T.part.first}-${T.part.last}; the chapter's glossary is split into parts written in page order, DECISIONS F2)` : ''}`}. A wrong convention here poisons every statement that uses it (in an earlier formalization, a glossary that read "Y^X" as all functions instead of continuous ones, and a reversed order on topologies, each caused a run of wrong statements that review missed). A Haiku agent wrote ${T.FILE}${basic || T.part ? '' : ` (and possibly ${SUBDIR}*.lean)`} and ${T.DOC}. Its summary: ${JSON.stringify(g)}

${CONVENTIONS}${SETLEVEL}

Read ${HB}/pipeline/DECISIONS.md sections 1, 2, 6 and 7, the glossary files, the doc, ${basic ? 'the Chapter 3 notation pages' : `the definition items ${JSON.stringify(T.def_ids)} in ${ITEMS} (python3 ${HB}/scripts/hb_items.py show <id>)`} and the page images ${pageListOf(T) || '(none)'}.${T.part && T.earlier.length ? ` Also read the earlier parts it builds on (${T.earlier.map(p => `${LT}/Halbeisen/Glossary/Ch${NN}/Part${p.k}.lean`).join(', ')}): nothing they define may be defined again, and names and conventions must agree with theirs.` : ''}
Check every entry:
1. Faithfulness to the book's definition, clause by clause, against the page image: quantifiers, strict versus non-strict, finite versus infinite, the direction of every order (Mathlib's filter order, the forcing order, coarser/finer for partitions), degenerate cases (empty sets, n = 0, r = 0), junk values of Mathlib totalisation (sInf of an empty set).
2. The mathlib / variant / new decision, and that each bridge lemma states the right relation (grep Mathlib to confirm names).
3. Typing: every named object is a typed definition; no topology instance on an existing type; universes per section 2.
4. The doc's "Reads as" lines describe the Lean, not the book; conventions at the top are complete.
5. Concepts the chapter's in-scope theorems use that no glossary entry covers.
6. The dropped-conditions file ${T.DROPPED}: it must list every notion whose Lean definition leaves out or weakens a condition of the book's definition (compare clause by clause in step 1), each with a precise "restore" instruction; a missing entry lets statements silently lose the condition (in the pilot, an example lost the claim that its homogeneous set was infinite). Create or complete it.
8. The segmentation review's notes for this chapter: read the "notes" and "decision_log" of ${HB}/items/ch${NN}.review.json${basic ? ' (if it exists)' : ''} and act on EVERY remark addressed to the glossary (degenerate cases to exclude, notions to reuse from an earlier chapter, names that must differ, suspected errata in a definition). In an earlier chapter that review warned that an axiom had to quantify over non-empty posets, the glossary ignored it, and the axiom as defined was false, which would have made every theorem assuming it vacuous.
9. Hypothesis-like definitions (an axiom or principle that later theorems ASSUME, such as Martin's Axiom or a choice or determinacy principle, and every cardinal defined as an sInf): check that the definition is not false or trivially true for a degenerate reason (empty type, empty family, n = 0), and prove a short sanity lemma beside it (the weakest instance holds; the defining set of an sInf is non-empty) whenever one is within easy reach; if not, record it in the dropped-conditions file with a restore instruction.${T.part ? `
7. Split glossary: the file imports exactly ${JSON.stringify(T.deps)} (besides Mathlib); the doc uses the headings "## Conventions", "## Named objects", "## Summary", "## Entries" and the standard table headers (scripts/hb_glossary.py merges the parts by heading); ${FILE} is not created or edited (it is a generated umbrella). Entries the writer marked "defined early" are listed in your changes so the later part points to them.` : ''}
Fix what is wrong directly in the files (you are now their only writer), keeping names stable where possible; run ${CHECK(T.FILE)} on every file you touch until CHECK OK, and \`${OVERLAP(T.FILE)}\` until OVERLAP OK. Never add sorry or axiom.
Write ${T.STATUS}.review.json with the object you return.`

const REVIEW_SCHEMA = {
  type: 'object',
  properties: {
    verdict: { type: 'string', enum: ['ok', 'fixed', 'needs_coordinator'] },
    changes: { type: 'array', items: { type: 'string' }, description: 'each change: entry, what was wrong, what it is now' },
    builds: { type: 'boolean' },
    decision_log: { type: 'array', items: { type: 'object', properties: { item: { type: 'string' }, kind: { type: 'string' }, text: { type: 'string' } }, required: ['item', 'kind', 'text'] }, description: 'conventions adopted or departures from the literal book reading, to be recorded' },
    open_questions: { type: 'array', items: { type: 'string' } },
    dropped_conditions: { type: 'array', items: { type: 'string' }, description: '"notion: condition dropped", as the dropped-conditions file now lists them' },
  },
  required: ['verdict', 'changes', 'builds', 'decision_log', 'open_questions', 'dropped_conditions'],
}

// Writer then review for one target; returns {g, r} (g null if the writer died twice).
async function writeAndReview(T) {
  phase('Glossary')
  let g = await agent(TASK(T), { label: `glossary ${labelOf(T)}`, phase: 'Glossary', model: 'haiku', schema: SCHEMA })
  if (!g) {
    log(`glossary agent ${labelOf(T)} died; retrying once`)
    g = await agent(TASK(T), { label: `glossary-retry ${labelOf(T)}`, phase: 'Glossary', model: 'haiku', schema: SCHEMA })
  }
  if (!g) return { g: null, r: null }
  if (!g.builds) log(`glossary ${labelOf(T)} does not build yet; the Opus review must fix it`)
  phase('Review')
  const r = await agent(REVIEW(T, g), { label: `review glossary ${labelOf(T)}`, phase: 'Review', model: 'opus', schema: REVIEW_SCHEMA })
  return { g, r }
}

if (!PARTS) {
  const { g, r } = await writeAndReview(target(null))
  if (!g) return { chapter: args.chapter, failed: true }
  return { chapter: args.chapter, module: MOD, glossary: briefG(g), review: briefR(r), ok: !!(r && r.builds && r.verdict !== 'needs_coordinator') }
}

// Split glossary: parts strictly in order (a part imports every earlier one).
const results = []
let stoppedAt = null
for (const part of PARTS) {
  const T = target(part)
  if (part.done) { log(`part ${part.k} already written and reviewed; skipped`); results.push({ part: part.k, module: T.MOD, skipped: true, ok: true }); continue }
  const { g, r } = await writeAndReview(T)
  const ok = !!(g && r && r.builds && r.verdict !== 'needs_coordinator')
  results.push({ part: part.k, module: T.MOD, glossary: briefG(g), review: briefR(r), failed: !g, ok })
  if (!ok) { stoppedAt = part.k; log(`part ${part.k} did not end with a building, accepted file; later parts not started`); break }
}
return {
  chapter: args.chapter, module: MOD, split: true, parts: results, stopped_at: stoppedAt,
  ok: stoppedAt === null && results.length === PARTS.length,
  next: stoppedAt === null
    ? [`python3 scripts/hb_glossary.py combine --chapter ${args.chapter}`, 'python3 scripts/hb_wire.py', `scripts/check.sh ${FILE}`, `python3 scripts/hb_overlap.py ${LT}/Halbeisen/Glossary/Ch${NN}/*.lean`]
    : [`inspect part ${stoppedAt} (status/glossary/ch${NN}.part${stoppedAt}.review.json), fix or delete its review status, regenerate the work-list and relaunch`],
}
