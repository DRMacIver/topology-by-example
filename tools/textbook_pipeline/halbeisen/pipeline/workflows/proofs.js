export const meta = {
  name: 'halbeisen-proofs',
  description: 'Haiku proves each frozen Halbeisen statement following the book (two rounds); a third Haiku round proves or labels what remains (STATEMENT_SUSPECT, PROOF_GAP, NEEDS_LATER_RESULT, NEEDS_MATHLIB_INFRA, STUCK)',
  whenToUse: 'Stage 5 of the Halbeisen pipeline, after the statement freeze commit. args from scripts/hb_worklist.py proofs --chapter N',
  phases: [
    { title: 'Prove', detail: 'Haiku, round 1', model: 'haiku' },
    { title: 'Prove again', detail: 'Haiku, round 2, only for files with sorry left', model: 'haiku' },
    { title: 'Diagnose', detail: 'Haiku, round 3: prove or label each remaining theorem', model: 'haiku' },
  ],
}

// args: { root, chapter: int, title: string, items: [{id, pages: [int]}] }   (in-scope items with sorry left)
// Compact args (hb_worklist.py --compact): items arrive as `it`: [[id, pages, kind, proof_status, deferred_parts, labels, notes, converted], ...]
// (trailing absent fields omitted, null for an absent middle one); expanded here in place to the object shape documented below.
if (args && Array.isArray(args.it) && !args.items) {
  const F = ['id', 'pages', 'kind', 'proof_status', 'deferred_parts', 'labels', 'notes', 'converted']
  args.items = args.it.map(r => { const o = {}; F.forEach((k, i) => { if (r[i] !== undefined && r[i] !== null) o[k] = r[i] }); return o })
}
if (!args || !args.root || !args.chapter || !Array.isArray(args.items)) throw new Error('args must be {root, chapter, title, items}')
const HB = `${args.root}/work/halbeisen`
const LT = `${args.root}/lean/Textbooks`
const MATHLIB = `${args.root}/work/halbeisen/build/.lake/packages/mathlib/Mathlib`
const NN = String(args.chapter).padStart(2, '0')
const pad = n => String(n).padStart(3, '0')
const fileOf = id => {
  let m
  if ((m = /^(\d+)\.S\.([a-z][a-z0-9_]*)$/.exec(id))) return `Halbeisen/Ch${NN}/S_${m[2]}.lean`
  if ((m = /^(\d+)\.(\d+)$/.exec(id))) return `Halbeisen/Ch${NN}/I${m[1]}_${m[2]}.lean`
  throw new Error(`no provable Lean file for item id ${id}`)
}
const PATH = it => `${LT}/${fileOf(it.id)}`
const SHOW = it => `python3 ${HB}/scripts/hb_items.py show '${it.id}'`
const IMGS = it => (it.pages || []).map(p => `${HB}/pages/p${pad(p)}.png`).join(', ')
const ST = (it, stage) => `${HB}/status/proofs/${it.id}/${stage}.json`
const CHECK = it => `cd ${HB} && scripts/check.sh ${PATH(it)}`

const CONVENTIONS = `The book's conventions that matter when you read a definition (full list: section 1 of ${HB}/pipeline/DECISIONS.md):
- Colourings are total functions; only their values on [S]^n matter. Members of [S]^n and fin(S) are Finsets; members of [ω]^ω are Set ℕ.
- The book's mad families are infinite; "countable" means finite or countably infinite.
- Cardinal characteristics are sInf definitions in Cardinal.{0}; the glossary has le_of_witness / exists_witness lemmas for them.
- Mathlib's filter order is reversed (F ≤ G: F has more sets); a free filter is F ≤ Filter.cofinite.
- Forcing posets: p ≤ q means q is stronger; the book's poset filter is Order.IsIdeal; Rasiowa–Sikorski is Order.idealOfCofinals.
Read a glossary definition before deciding that a hypothesis is missing: several book notions contain clauses Mathlib's do not.`

const SCHEMA = { type: 'object', properties: {
  proved: { type: 'array', items: { type: 'string' }, description: 'bare names (no prose) of theorems in the file that now have complete proofs' },
  unproved: { type: 'array', items: { type: 'string' }, description: 'bare names (no prose) of theorems that still contain sorry; empty if none' },
  check_ok: { type: 'boolean', description: 'true iff scripts/check.sh (no --allow-sorry) prints CHECK OK' },
  labels: { type: 'array', items: { type: 'object', properties: {
    name: { type: 'string' },
    label: { type: 'string', enum: ['STATEMENT_SUSPECT', 'PROOF_GAP', 'NEEDS_LATER_RESULT', 'NEEDS_MATHLIB_INFRA', 'STUCK'] },
    reason: { type: 'string', description: 'for STATEMENT_SUSPECT a counterexample checked against the glossary definitions the statement uses; otherwise where/what' } }, required: ['name', 'label', 'reason'] },
    description: 'round 3 only: one entry per theorem still unproved' },
  imports_added: { type: 'array', items: { type: 'string' } },
  notes: { type: 'string', description: 'what you did and what is left, for the next session' },
}, required: ['proved', 'unproved', 'check_ok', 'labels', 'imports_added', 'notes'] }

const BASE = it => `Context: a Lean 4 + Mathlib formalization of Halbeisen's *Combinatorial Set Theory* (3rd ed.) in the book owner's repository. Files under ${HB} are private working notes; the Lean file you edit will be published, so comments are in your own words, never the book's.

${PATH(it)} states the results of item ${it.id} (Chapter ${args.chapter}, "${args.title}") in Lean, with proofs \`sorry\`. The book's proof is in the item: run \`${SHOW(it)}\`; its pages are ${IMGS(it)} (look at them when a formula in the transcription is unclear).

Prove every theorem in ${PATH(it)}. Follow the book's argument, turning each step into Lean; results the book calls obvious or leaves to the reader are proved like anything else. Use Mathlib freely for routine steps: search ${MATHLIB} with grep for exact names and statements, never guess a name. The glossary (${LT}/Halbeisen/Glossary/, explained in ${HB}/glossary/*.md) has the definitions and bridge lemmas to Mathlib.

${CONVENTIONS}

Earlier results of the book are already stated in ${LT}/Halbeisen/Ch*/ (grep for them by keyword or by their docstring "Halbeisen <id>."). To use one, add \`import Halbeisen.ChNN.<File>\` at the top of your file. Only import items that come EARLIER in the book than ${it.id} (earlier chapter, or earlier in ${HB}/items/ch${NN}.json). If check.sh reports CHECK IMPORT-FAIL because an imported file is being edited by another session, wait a minute (sleep 60) and retry, up to 5 times; never edit that file.

Rules: keep every statement exactly as it is — same names, binders, hypotheses and conclusions; do not delete or rename any declaration, including Cited, RelatedResult and Unproved definitions (a script compares statements with the frozen version). Edit only ${PATH(it)}. Declare helper lemmas and definitions \`private\`. Leave no sorry; never use axiom, native_decide, set_option maxHeartbeats or any other banned construct of DECISIONS H5. Compile with \`${CHECK(it)}\` (never lake build) and keep going until it prints CHECK OK: no errors and no warnings of any kind. Before you stop, run \`python3 ${HB}/scripts/hb_freeze.py diff ${PATH(it)}\`: it must report no changed or missing statements. When a theorem is proved, update the docstrings and comments that describe its proof: no wording such as "placeholder proof", "not yet formalized" or "proved by sorry" may survive in a proved file, and never write the word sorry or any banned word of DECISIONS H5 in a comment (the audit scans comments).`

const STATUS_NOTE = (it, stage) => `\n\nWhen you stop, write ${ST(it, stage)} with the object you return.`

const ROUND2 = (it, r1) => `${BASE(it)}

The file already contains work from an earlier session. Still unproved: ${r1.unproved.join(', ')}. Its notes: ${r1.notes}${STATUS_NOTE(it, 'r2')}`

const DIAGNOSE = (it, r) => `${BASE(it)}

Two earlier sessions proved part of this file. Still unproved: ${r.unproved.join(', ')}. Their notes: ${r.notes}

If, after a genuine attempt, a theorem cannot be proved, leave sorry in it and give it exactly one label (DECISIONS section 8 L):
- STATEMENT_SUSPECT: the Lean statement is false, or does not say what the book says. Give a counterexample and check it against the glossary definitions the statement actually uses (read them: several of the book's notions carry clauses Mathlib's lack, e.g. mad families are infinite).
- PROOF_GAP: the book's argument has a gap or an error (say where).
- NEEDS_LATER_RESULT: the proof needs a result from later in the book (say which).
- NEEDS_MATHLIB_INFRA: substantial missing library support (say what).
- STUCK: none of the above (say what you tried).${STATUS_NOTE(it, 'r3')}`

const clean = r => r && ({ ...r,
  unproved: (r.unproved || []).map(n => n.trim()).filter(n => n && !/\s/.test(n)),
  proved: (r.proved || []).map(n => n.trim()).filter(n => n && !/\s/.test(n)) })
const done = r => r && r.unproved.length === 0 && r.check_ok

const results = await pipeline(args.items,
  it => agent(BASE(it) + STATUS_NOTE(it, 'r1'), { label: `prove ${it.id}`, phase: 'Prove', model: 'haiku', schema: SCHEMA }).then(r1 => ({ r1: clean(r1) })),
  (r, it) => (!r.r1 || done(r.r1)) ? r :
    agent(ROUND2(it, r.r1), { label: `prove2 ${it.id}`, phase: 'Prove again', model: 'haiku', schema: SCHEMA }).then(r2 => ({ ...r, r2: clean(r2) })),
  (r, it) => { const last = r.r2 || r.r1; return (!last || done(last)) ? r :
    agent(DIAGNOSE(it, last), { label: `diagnose ${it.id}`, phase: 'Diagnose', model: 'haiku', schema: SCHEMA }).then(r3 => ({ ...r, r3: clean(r3) })) },
)

const out = args.items.map((it, i) => {
  const r = results[i]
  const last = r && (r.r3 || r.r2 || r.r1)
  if (!last) return { id: it.id, failed: true }
  return { id: it.id, rounds: r.r3 ? 3 : r.r2 ? 2 : 1, proved: done(last), check_ok: last.check_ok,
    unproved: last.unproved, labels: last.labels || [], imports_added: [...new Set([...(r.r1 ? r.r1.imports_added : []), ...(r.r2 ? r.r2.imports_added : []), ...(r.r3 ? r.r3.imports_added : [])])] }
})
const count = lab => out.filter(o => (o.labels || []).some(l => l.label === lab)).map(o => o.id)
return {
  chapter: args.chapter, items: out.length,
  proved_round1: out.filter(o => o.rounds === 1 && o.proved).length,
  proved: out.filter(o => o.proved).length,
  open: out.filter(o => !o.failed && !o.proved).map(o => o.id),
  failed: out.filter(o => o.failed).map(o => o.id),
  STATEMENT_SUSPECT: count('STATEMENT_SUSPECT'), PROOF_GAP: count('PROOF_GAP'),
  NEEDS_LATER_RESULT: count('NEEDS_LATER_RESULT'), NEEDS_MATHLIB_INFRA: count('NEEDS_MATHLIB_INFRA'), STUCK: count('STUCK'),
  // Per-item details are in status/proofs/<id>/*.json (kept short on purpose: the coordinator reads this value).
  not_proved: out.filter(o => !o.proved).map(o => ({ id: o.id, rounds: o.rounds, labels: o.labels, unproved: o.unproved })),
  imports_added: out.filter(o => (o.imports_added || []).length).length,
  next: 'python3 scripts/audit.py <freeze-sha>; scripts/check_all.sh; then finisher.js mode triage for STATEMENT_SUSPECT/PROOF_GAP, mode finish for the rest',
}
