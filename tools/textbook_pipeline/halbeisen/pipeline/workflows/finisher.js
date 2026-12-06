export const meta = {
  name: 'halbeisen-finisher',
  description: 'Closes out a chapter of the Halbeisen proofs: Opus triage of STATEMENT_SUSPECT/PROOF_GAP labels, Haiku retries, capped Opus finisher attempts that convert what is still unproved into Unproved propositions, and the rewiring of dependents',
  whenToUse: 'Stage 6 of the Halbeisen pipeline. args.mode is triage | retry | finish | rewire; work-lists from scripts/hb_worklist.py finisher --mode M --chapter N',
  phases: [
    { title: 'Triage', detail: 'Opus checks each STATEMENT_SUSPECT / PROOF_GAP label against the image and glossary', model: 'opus' },
    { title: 'Haiku retry', detail: 'standard proof prompt again (after triage or after dependencies were proved)', model: 'haiku' },
    { title: 'Opus finisher', detail: 'capped attempts per item; the last attempt converts to Unproved if still open', model: 'opus' },
    { title: 'Rewire', detail: 'Haiku gives dependents of a converted theorem an explicit hypothesis', model: 'haiku' },
    { title: 'Rewire review', detail: 'Opus reviews each rewired statement', model: 'opus' },
  ],
}

// args: { root, chapter: int, title: string, mode: 'triage'|'retry'|'finish'|'rewire', attempts: int (finish; default 2),
//         items: [{id, pages: [int], labels?: [{name,label,reason}], notes?: string, converted?: [full names]}] }
// Compact args (hb_worklist.py --compact): items arrive as `it`: [[id, pages, kind, proof_status, deferred_parts, labels, notes, converted], ...]
// (trailing absent fields omitted, null for an absent middle one); expanded here in place to the object shape documented below.
if (args && Array.isArray(args.it) && !args.items) {
  const F = ['id', 'pages', 'kind', 'proof_status', 'deferred_parts', 'labels', 'notes', 'converted']
  args.items = args.it.map(r => { const o = {}; F.forEach((k, i) => { if (r[i] !== undefined && r[i] !== null) o[k] = r[i] }); return o })
}
if (!args || !args.root || !args.chapter || !args.mode || !Array.isArray(args.items)) throw new Error('args must be {root, chapter, title, mode, items}')
const HB = `${args.root}/work/halbeisen`
const LT = `${args.root}/lean/Textbooks`
const MATHLIB = `${args.root}/work/halbeisen/build/.lake/packages/mathlib/Mathlib`
const NN = String(args.chapter).padStart(2, '0')
const pad = n => String(n).padStart(3, '0')
const ATTEMPTS = Math.max(1, Math.min(args.attempts || 2, 4))
const fileOf = id => {
  let m
  if ((m = /^RR\.(\d+)$/.exec(id))) return `Halbeisen/Ch${NN}/RR${pad(Number(m[1]))}.lean`
  if ((m = /^(\d+)\.S\.([a-z][a-z0-9_]*)$/.exec(id))) return `Halbeisen/Ch${NN}/S_${m[2]}.lean`
  if ((m = /^(\d+)\.(\d+)$/.exec(id))) return `Halbeisen/Ch${NN}/I${m[1]}_${m[2]}.lean`
  throw new Error(`no Lean file for item id ${id}`)
}
const PATH = it => `${LT}/${fileOf(it.id)}`
const SHOW = it => `python3 ${HB}/scripts/hb_items.py show '${it.id}'`
const IMGS = it => (it.pages || []).map(p => `${HB}/pages/p${pad(p)}.png`).join(', ')
const ST = (it, stage) => `${HB}/status/proofs/${it.id}/${stage}.json`
const CHECK = it => `cd ${HB} && scripts/check.sh ${PATH(it)}`

const LABEL = { type: 'object', properties: {
  name: { type: 'string' },
  label: { type: 'string', enum: ['STATEMENT_SUSPECT', 'PROOF_GAP', 'NEEDS_LATER_RESULT', 'NEEDS_MATHLIB_INFRA', 'STUCK'] },
  reason: { type: 'string' } }, required: ['name', 'label', 'reason'] }
const LOG = { type: 'array', items: { type: 'object', properties: {
  item: { type: 'string' }, kind: { type: 'string', enum: ['erratum', 'statement_correction', 'unproved', 'rewire', 'degenerate_case'] }, text: { type: 'string' } }, required: ['item', 'kind', 'text'] } }
const PROOF_SCHEMA = { type: 'object', properties: {
  proved: { type: 'array', items: { type: 'string' } },
  unproved: { type: 'array', items: { type: 'string' } },
  check_ok: { type: 'boolean' },
  labels: { type: 'array', items: LABEL },
  converted: { type: 'array', items: { type: 'string' }, description: 'full names of the Halbeisen.Unproved.* definitions you created (last attempt only)' },
  dependents: { type: 'array', items: { type: 'string' }, description: 'files outside this one that use a converted theorem (grep result), for the rewire stage' },
  decision_log: LOG,
  notes: { type: 'string' },
}, required: ['proved', 'unproved', 'check_ok', 'labels', 'converted', 'dependents', 'decision_log', 'notes'] }

const CONTEXT = `Context: a Lean 4 + Mathlib formalization of Halbeisen's *Combinatorial Set Theory* (3rd ed.) in the book owner's repository. Files under ${HB} are private working notes; Lean files under ${LT}/Halbeisen will be published, so comments and docstrings are in your own words, never the book's.`

const BASE = it => `${CONTEXT}

${PATH(it)} states the results of item ${it.id} (Chapter ${args.chapter}, "${args.title}"). The book's proof is in the item: run \`${SHOW(it)}\`; page images ${IMGS(it)}.

Prove every theorem in ${PATH(it)} that still contains sorry. Follow the book's argument; use Mathlib freely for routine steps (grep ${MATHLIB} for exact names; never guess). The glossary (${LT}/Halbeisen/Glossary/, docs ${HB}/glossary/*.md) has the definitions and Mathlib bridges; read a definition before concluding a hypothesis is missing (the book's conventions are in section 1 of ${HB}/pipeline/DECISIONS.md). Earlier results are stated in ${LT}/Halbeisen/Ch*/: import them (\`import Halbeisen.ChNN.<File>\`) if they come earlier in the book than ${it.id}. If check.sh reports CHECK IMPORT-FAIL because an imported file is being edited elsewhere, wait (sleep 60) and retry, up to 5 times.
Keep every statement exactly as it is; do not delete or rename declarations (including Cited, RelatedResult, Unproved). Edit only ${PATH(it)}. Helpers are private. No sorry in the end, no axiom, native_decide, maxHeartbeats or other banned construct (DECISIONS H5). Compile with \`${CHECK(it)}\` until CHECK OK (no errors, no warnings). Before you stop, run \`python3 ${HB}/scripts/hb_freeze.py diff ${PATH(it)}\`: it must report no changed or missing statements.`

// ---- triage -------------------------------------------------------------------------------------
const TRIAGE_SCHEMA = { type: 'object', properties: {
  decisions: { type: 'array', items: { type: 'object', properties: {
    name: { type: 'string' },
    verdict: { type: 'string', enum: ['false_alarm', 'statement_corrected', 'erratum', 'gap_confirmed', 'unclear_intent'] },
    reason: { type: 'string' } }, required: ['name', 'verdict', 'reason'] } },
  compiles: { type: 'boolean', description: 'check.sh --allow-sorry prints CHECK OK after your edits' },
  rerun: { type: 'boolean', description: 'true if Haiku should attempt the proofs again' },
  decision_log: LOG,
}, required: ['decisions', 'compiles', 'rerun', 'decision_log'] }

const TRIAGE = it => `${CONTEXT}

You are the triage gate for ${it.id} (Chapter ${args.chapter}). A Haiku prover could not prove some theorems of ${PATH(it)} and labelled them:
${(it.labels || []).map(l => `- ${l.label} ${l.name}: ${l.reason}`).join('\n')}
${it.notes ? `Prover notes: ${it.notes}` : ''}

A believed false STATEMENT_SUSPECT changes a correct statement; an ignored true one wastes every later attempt. Check each label yourself: the item (\`${SHOW(it)}\`), the page images ${IMGS(it)} (the authority over the transcription), the glossary definitions the statement actually uses (${LT}/Halbeisen/Glossary/, ${HB}/glossary/*.md), and ${HB}/pipeline/DECISIONS.md sections 1, 7 and 8. Verify any counterexample on paper against those definitions.
For each labelled theorem decide:
- false_alarm: the statement is right (the counterexample fails, e.g. a glossary notion already contains the "missing" clause). Do not add a proof outline anywhere: the retry gets the standard prompt.
- statement_corrected: the Lean does not say what the book says (a translation error). Correct the statement to the book's, keep the proof sorry, log a statement_correction with old and new statement.
- erratum: the book's claim is false as literally stated but its intent is clear. Formalise the intended claim (docstring says what differs), log an erratum with the counterexample (DECISIONS E1).
- gap_confirmed: the statement is right but the book's argument fails (PROOF_GAP); the prover should find another route. Log it.
- unclear_intent: the statement is false and the book's intent is not clear: leave it; it will become Unproved with this explanation.
You are the only writer of ${PATH(it)} now. After edits, \`cd ${HB} && scripts/check.sh --allow-sorry ${PATH(it)}\` must print CHECK OK. Write ${ST(it, 'triage')} with the object you return.`

// ---- finisher -----------------------------------------------------------------------------------
const FINISH = (it, k, prev) => `${BASE(it)}

Earlier sessions with a smaller model could not finish this file${prev ? `, and so far neither could you (attempt ${k - 1} notes: ${prev.notes}; still unproved: ${prev.unproved.join(', ')})` : ''}. ${it.notes ? `Their notes: ${it.notes}` : ''}
This is attempt ${k} of ${ATTEMPTS}.${k < ATTEMPTS ? `
If you cannot finish, leave sorry where needed, label each open theorem in "labels" (STATEMENT_SUSPECT with a checked counterexample, NEEDS_MATHLIB_INFRA, or STUCK), and write precise notes for the next attempt.` : `
This is the LAST attempt. If after a genuine attempt a theorem T still cannot be proved, convert it as DECISIONS section 5 prescribes:
1. Replace \`theorem T … := …\` by \`def Unproved.T : Prop := <the same statement, with the binders turned into ∀ / explicit quantifiers>\` with a docstring starting "Halbeisen ${it.id} (not yet proved by this formalization)." followed by the label and a one-line reason (STATEMENT_SUSPECT with counterexample, NEEDS_MATHLIB_INFRA, or STUCK).
2. Any other theorem in this file whose proof used T takes \`(hT : Halbeisen.Unproved.T)\` as an explicit hypothesis instead (log a "rewire" entry with old and new statement).
3. Grep ${LT}/Halbeisen for other files that use T (by its full name) and list them in "dependents" — do not edit them.
4. Log one "unproved" decision_log entry per converted theorem. List the new full names in "converted".
The file must then print CHECK OK with \`${CHECK(it)}\` (no sorry left anywhere in it).`}
Write ${ST(it, `finish${k}`)} with the object you return.`

// ---- rewire -------------------------------------------------------------------------------------
const REWIRE_SCHEMA = { type: 'object', properties: {
  changed: { type: 'array', items: { type: 'object', properties: { declaration: { type: 'string' }, old: { type: 'string' }, new: { type: 'string' } }, required: ['declaration', 'old', 'new'] } },
  check_ok: { type: 'boolean' },
  notes: { type: 'string' },
}, required: ['changed', 'check_ok', 'notes'] }

const REWIRE = it => `${CONTEXT}

The theorem(s) ${(it.converted || []).join(', ')} could not be proved and are now propositions (\`def … : Prop\` in namespace Halbeisen.Unproved; DECISIONS section 5). ${PATH(it)} (item ${it.id}) uses them, so it no longer compiles.
For each declaration in ${PATH(it)} whose proof used one of them: add an explicit hypothesis \`(h<Name> : Halbeisen.Unproved.<Name>)\` (placed after the existing binders), use it in the proof where the theorem was used, and add "assuming Halbeisen <id of the unproved item> (not yet proved)" to its docstring. Change nothing else: no other hypothesis, no other statement. If a proof can easily avoid the unproved result altogether, do that instead and change no statement.
Compile with \`${CHECK(it)}\` until CHECK OK. Edit only ${PATH(it)}. Write ${ST(it, 'rewire')} with the object you return, listing every changed statement (old and new).`

const RW_REVIEW_SCHEMA = { type: 'object', properties: {
  verdict: { type: 'string', enum: ['accept', 'corrected', 'needs_coordinator'] },
  check_ok: { type: 'boolean' },
  decision_log: LOG,
  notes: { type: 'string' },
}, required: ['verdict', 'check_ok', 'decision_log', 'notes'] }

const RW_REVIEW = (it, rw) => `${CONTEXT}

Review a mechanical statement change in ${PATH(it)} (item ${it.id}): because ${(it.converted || []).join(', ')} became Unproved propositions, a Haiku agent changed these statements: ${JSON.stringify(rw ? rw.changed : null)}. Notes: ${rw ? rw.notes : '(the agent died)'}.
Confirm that the only change to each statement is the added hypothesis of the right Unproved proposition, that nothing else changed (compare with the frozen statements: \`python3 ${HB}/scripts/hb_freeze.py diff ${PATH(it)}\`; never run git), and that the file prints CHECK OK with \`${CHECK(it)}\`. Correct it if not (you are its only writer now). Return a "rewire" decision_log entry per changed statement (old -> new). Write ${ST(it, 'rewire-review')} with the object you return.`

const clean = r => r && ({ ...r, unproved: (r.unproved || []).map(n => n.trim()).filter(n => n && !/\s/.test(n)) })

let results
if (args.mode === 'triage') {
  phase('Triage')
  results = await pipeline(args.items,
    it => agent(TRIAGE(it), { label: `triage ${it.id}`, phase: 'Triage', model: 'opus', schema: TRIAGE_SCHEMA }),
    (t, it) => (!t || !t.rerun) ? { triage: t } :
      agent(BASE(it) + `\n\nWrite ${ST(it, 'retry-after-triage')} with the object you return.`, { label: `retry ${it.id}`, phase: 'Haiku retry', model: 'haiku', schema: PROOF_SCHEMA }).then(r => ({ triage: t, retry: clean(r) })),
  )
} else if (args.mode === 'retry') {
  phase('Haiku retry')
  results = await pipeline(args.items,
    it => agent(BASE(it) + `\n\nWrite ${ST(it, 'retry')} with the object you return.`, { label: `retry ${it.id}`, phase: 'Haiku retry', model: 'haiku', schema: PROOF_SCHEMA }).then(r => ({ retry: clean(r) })),
  )
} else if (args.mode === 'finish') {
  phase('Opus finisher')
  // Attempts on one item are sequential (each sees the last one's notes); items run in parallel.
  results = await pipeline(args.items, async it => {
    let prev = null
    for (let k = 1; k <= ATTEMPTS; k++) {
      const r = clean(await agent(FINISH(it, k, prev), { label: `finish${k} ${it.id}`, phase: 'Opus finisher', model: 'opus', schema: PROOF_SCHEMA }))
      if (!r) continue
      prev = r
      if (r.unproved.length === 0 && r.check_ok) break
    }
    return { finish: prev }
  })
} else if (args.mode === 'rewire') {
  phase('Rewire')
  results = await pipeline(args.items,
    it => agent(REWIRE(it), { label: `rewire ${it.id}`, phase: 'Rewire', model: 'haiku', schema: REWIRE_SCHEMA }),
    (rw, it) => agent(RW_REVIEW(it, rw), { label: `rewire-review ${it.id}`, phase: 'Rewire review', model: 'opus', schema: RW_REVIEW_SCHEMA }).then(rv => ({ rewire: rw, review: rv })),
  )
} else {
  throw new Error(`unknown mode ${args.mode}`)
}

const out = args.items.map((it, i) => ({ id: it.id, ...(results[i] || { failed: true }) }))
const last = o => o.finish || o.retry || null
return {
  chapter: args.chapter, mode: args.mode, items: out.length,
  failed: out.filter(o => o.failed).map(o => o.id),
  proved: out.filter(o => last(o) && last(o).unproved.length === 0 && last(o).check_ok).map(o => o.id),
  still_open: out.filter(o => last(o) && last(o).unproved.length > 0).map(o => `${o.id}: ${last(o).unproved.join(', ')}`),
  triage: out.filter(o => o.triage).map(o => ({ id: o.id, decisions: o.triage.decisions.map(d => `${d.name}: ${d.verdict}`) })),
  converted: out.flatMap(o => (o.finish && o.finish.converted) || []),
  dependents: [...new Set(out.flatMap(o => (o.finish && o.finish.dependents) || []))],
  rewired: out.filter(o => o.review).map(o => `${o.id}: ${o.review.verdict}`),
  decision_log: out.flatMap(o => [...((o.triage && o.triage.decision_log) || []), ...((o.finish && o.finish.decision_log) || []), ...((o.review && o.review.decision_log) || [])]),
}
