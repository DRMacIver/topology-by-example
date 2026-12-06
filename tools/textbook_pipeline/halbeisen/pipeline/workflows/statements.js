export const meta = {
  name: 'halbeisen-statements',
  description: 'Haiku translates each in-scope Halbeisen item (or Related Result) into a Lean statement with sorry proofs; a blind Haiku back-translates from the Lean alone; a Haiku comparator checks against the book and page image (with a degenerate-witness probe); a restricted Haiku fixer repairs; Opus reviews every fixer change, every statement-changing judgement call, every doubtful item and a fixed sample of the rest',
  whenToUse: 'Stage 4 (mode items) and the Related Results stage (mode related) of the Halbeisen pipeline. args from scripts/hb_worklist.py statements|related --chapter N',
  phases: [
    { title: 'Translate', detail: 'Haiku writes the item file, proofs sorry (Related Results: a Prop definition)', model: 'haiku' },
    { title: 'Back-translate', detail: 'Haiku reads only the Lean and the glossary and says what it states', model: 'haiku' },
    { title: 'Compare', detail: 'Haiku compares the reading with the book item and the page image, and probes degenerate witnesses', model: 'haiku' },
    { title: 'Fix', detail: 'restricted Haiku fixer, only for items judged unfaithful', model: 'haiku' },
    { title: 'Review', detail: 'Opus reviews fixer changes, statement-changing flags, doubtful or non-compiling items, and a deterministic sample', model: 'opus' },
  ],
}

// args: { root, chapter: int, title: string, mode: 'items' | 'related',
//         glossary: [glossary module names the items may use, e.g. 'Halbeisen.Glossary.Ch04'],
//         dropped: [{notion, lean, dropped, restore, glossary}]  (glossary/*.dropped.json of those modules),
//         sample_every: int (Opus reviews unflagged items whose id hashes to 0 mod this; 0 = no sample),
//         items: [{id, pages: [int], kind, proof_status, deferred_parts: int}] }   (from hb_worklist.py; done items excluded)
// Compact args (hb_worklist.py --compact): items arrive as `it`: [[id, pages, kind, proof_status, deferred_parts, labels, notes, converted], ...]
// (trailing absent fields omitted, null for an absent middle one); expanded here in place to the object shape documented below.
if (args && Array.isArray(args.it) && !args.items) {
  const F = ['id', 'pages', 'kind', 'proof_status', 'deferred_parts', 'labels', 'notes', 'converted']
  args.items = args.it.map(r => { const o = {}; F.forEach((k, i) => { if (r[i] !== undefined && r[i] !== null) o[k] = r[i] }); return o })
}
if (!args || !args.root || !args.chapter || !Array.isArray(args.items) || !Array.isArray(args.glossary)) throw new Error('args must be {root, chapter, title, mode, glossary, dropped, sample_every, items}')
const RELATED = args.mode === 'related'
const HB = `${args.root}/work/halbeisen`
const LT = `${args.root}/lean/Textbooks`
const MATHLIB = `${args.root}/work/halbeisen/build/.lake/packages/mathlib/Mathlib`
const NN = String(args.chapter).padStart(2, '0')
const pad = n => String(n).padStart(3, '0')
const DROPPED = Array.isArray(args.dropped) ? args.dropped : []
const SAMPLE_EVERY = Number.isInteger(args.sample_every) ? args.sample_every : (RELATED ? 2 : 4)
// DECISIONS F1: file of an item id (scripts/hb_common.py implements the same mapping).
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
const ST = (it, stage) => `${HB}/status/statements/${it.id}/${stage}.json`
const CHECK = it => `cd ${HB} && scripts/check.sh --allow-sorry ${PATH(it)}`
const OVERLAP = it => `cd ${HB} && python3 scripts/hb_overlap.py ${PATH(it)}`
// args.glossary lists every glossary module the chapter builds on, the chapter's own module LAST; item files
// import only that last module (it imports the others).
const IMPORT = args.glossary[args.glossary.length - 1]
const GLOSS_LEAN = args.glossary.map(m => `${LT}/${m.replace(/\./g, '/')}.lean`).join(', ')
const GLOSS_DOCS = args.glossary.map(m => `${HB}/glossary/${m.split('.').pop().toLowerCase()}.md`).join(', ')

// Deterministic sample (same hash in scripts/hb_worklist.py): stable across relaunches, independent of order.
const hashId = id => { let h = 5381; for (const ch of id) h = ((h * 33) ^ ch.codePointAt(0)) >>> 0; return h }
const sampled = id => SAMPLE_EVERY > 0 && hashId(id) % SAMPLE_EVERY === 0

const CONTEXT = `Context: a Lean 4 + Mathlib formalization of Halbeisen's *Combinatorial Set Theory* (3rd ed.) in the book owner's repository. Files under ${HB} (items, transcriptions, glossary docs, page images) are private working notes. Lean files under ${LT}/Halbeisen will be published, so they never contain the book's text: docstrings paraphrase briefly in your own words and cite the item number.`

const DROPPED_FILE = typeof args.dropped_file === 'string' ? args.dropped_file : null
const DROPPED_TEXT = DROPPED_FILE
  ? `Glossary notions that deliberately DROP a condition of the book's definition (DECISIONS S7) are listed in the JSON file ${DROPPED_FILE} (a list of {notion, lean, dropped, restore, glossary}; it may be empty). READ IT. Wherever the item uses one of these notions and the book relies on the dropped condition, the statement must restore it explicitly, as the entry's "restore" field says.`
  : DROPPED.length
  ? `Glossary notions that deliberately DROP a condition of the book's definition (DECISIONS S7). Wherever the item uses one of these words and the book relies on the dropped condition, the statement must restore it explicitly:\n${DROPPED.map(d => `- "${d.notion}" (${d.lean}) drops: ${d.dropped}. Restore: ${d.restore}`).join('\n')}`
  : 'No glossary notion of this chapter is recorded as dropping a condition of the book\'s definition.'

const WITNESS = `Explicit witnesses (DECISIONS S7): when the book exhibits a specific object — a particular colouring, set, sequence, graph, even after "for example" or "e.g." — that is a claim about THAT object. State it about the named object (a \`-- LOCAL DEF\` of the object plus a theorem about it); you may in addition state the existential, derived from it. A bare "∃ X, …" where the book gave a witness is not faithful.`

// Chapter 3 only (DECISIONS R16-R19): the set level on ZFSet and the per-item level table.
const SETLEVEL = Number(args.chapter) === 3 ? `
- Chapter 3 (DECISIONS R16-R19, read them in full): the level and Lean shape of THIS item are in ${HB}/pipeline/ch03-levels.md (table A); follow it, and flag reading_choice if you depart from it. Pure-set claims are on ZFSet.{u}: classes are ZFClass.{u} (never the deprecated Class), class functions total ZFSet.{u} → ZFSet.{u}, "for every formula" = for every Lean predicate; uniqueness of a class function only on its domain; G|α is the set restrict G α; the book's limit ordinals include ∅; never state "axiom X implies Y" with the axiom as a hypothesis (state Y). Ordinal arithmetic is Mathlib's Ordinal, cardinals Mathlib's Cardinal. Pinned Mathlib sources: ${HB}/build/.lake/packages/mathlib/Mathlib if the path above does not exist.` : ''

const CONVENTIONS = `The book's standing conventions (full rules in section 1 of ${HB}/pipeline/DECISIONS.md):
- ω is ℕ; a number n used as a set is Finset.range n / Set.Iio n; "positive r" is (r : ℕ) (hr : 0 < r) and r colours are Fin r.
- Members of [S]^n and fin(S) = [S]^{<ω} are Finsets; members of P(ω) and [ω]^ω are Set ℕ. Colourings are TOTAL functions (Finset α → Fin r, Set ℕ → Fin 2); a statement mentions only their values on the book's domain.
- x ⊆* y is (x \\ y).Finite; f <* g is eventual strict domination. The book's mad families are infinite. "Countable" means finite or countably infinite.
- Cardinal characteristics are Cardinal.{0} glossary definitions; 𝔠 = Cardinal.continuum; ℵ₁ = Cardinal.aleph 1; |A| = Cardinal.mk.
- Filters on ω: Filter ℕ / Ultrafilter ℕ, Mathlib's order reversed (F ≤ G: F has more sets); "free" = F ≤ Filter.cofinite.
- Forcing posets (Chapter 14 on): Preorder, p ≤ q means q is STRONGER; dense = IsCofinal; open = IsUpperSet; the book's poset filter = Order.IsIdeal; antichain = pairwise incompatible (glossary), NOT Mathlib's IsAntichain. MA and CH are glossary Props used as explicit hypotheses.
- Named objects (R14) are glossary definitions: state claims about THAT object, not "∃ X, ...". A topology lives on its glossary type synonym; use it, never a bare Set ℕ.
- Universes: objects on ω in Type; results about arbitrary sets universe-polymorphic (declare "universe u"; auto-bound implicits are off).${SETLEVEL}
${WITNESS}
${DROPPED_TEXT}`

// Flag kinds. The first four change what the statement says and send the item to the Opus review; the others are
// routine notes and do not (DECISIONS S8).
const REVIEW_FLAG_KINDS = ['hypothesis_added', 'hypothesis_removed', 'reading_choice', 'suspected_erratum']
const FLAG_KINDS = [...REVIEW_FLAG_KINDS, 'local_def', 'convention', 'deferred_part', 'note']

const TR_SCHEMA = { type: 'object', properties: {
  status: { type: 'string', enum: ['translated', 'no_claim'], description: 'no_claim only if, on reading, the item asserts nothing formal' },
  declarations: { type: 'array', items: { type: 'object', properties: {
    name: { type: 'string', description: 'full name, e.g. Halbeisen.exists_infinite_homogeneous' },
    kind: { type: 'string', enum: ['theorem', 'cited', 'related_result', 'local_def'] } }, required: ['name', 'kind'] } },
  compiles: { type: 'boolean', description: 'true iff check.sh --allow-sorry prints CHECK OK' },
  flags: { type: 'array', description: 'judgement calls only; do not report what you did NOT do ("no LOCAL DEF", "proofs are sorry")', items: { type: 'object', properties: {
    kind: { type: 'string', enum: FLAG_KINDS, description: 'hypothesis_added: a hypothesis the book does not write (S3 degenerate case included); hypothesis_removed: a hypothesis the book writes and the Lean omits; reading_choice: the book\'s words admit two readings that give DIFFERENT statements and you chose one; suspected_erratum: you believe the book\'s sentence is false or garbled as written (give at least two candidate intended readings in text); local_def / convention / deferred_part / note: routine' },
    text: { type: 'string' } }, required: ['kind', 'text'] } },
  glossary_gaps: { type: 'array', description: 'notions the glossary should have but does not', items: { type: 'object', properties: {
    notion: { type: 'string', description: 'the book\'s term, lower case, singular, no notation (e.g. "rigid motion", "unconditional basis")' },
    handled: { type: 'string', enum: ['local_def', 'unfolded', 'missing'], description: 'local_def: defined in this file after -- LOCAL DEF; unfolded: written out inline; missing: could not be stated' },
    note: { type: 'string' } }, required: ['notion', 'handled', 'note'] } },
}, required: ['status', 'declarations', 'compiles', 'flags', 'glossary_gaps'] }

const TRANSLATE = it => `${CONTEXT}

Translate ${RELATED ? `Related Result ${it.id.slice(3)}` : `item ${it.id}`} of Chapter ${args.chapter} ("${args.title}") into Lean 4 statements.

${CONVENTIONS}

1. See the item: run \`${SHOW(it)}\` (statement, proof, proof_status, deferred_parts, refs). Look at its page image(s) ${IMGS(it)}: the transcription can lose decorations, and the image is the authority.
2. Read ${HB}/pipeline/DECISIONS.md sections 1, 2, 4, 5, 6 and 7 (they are the rules), and the glossary: Lean ${GLOSS_LEAN} and docs ${GLOSS_DOCS} (Conventions, Named objects, Summary, then the entries you need). Look up exact Lean names and signatures in the glossary files; search ${MATHLIB} with grep for every Mathlib name you use; never guess a name.
3. Write ${PATH(it)} using the exact header and module-docstring template of DECISIONS H1 (title "# ${RELATED ? `Halbeisen, Related Result ${it.id.slice(3)}` : `Halbeisen ${it.id}`}: <short description>", the disclosure paragraph verbatim), importing ${IMPORT} (plus, only if a statement needs a Cited, RelatedResult or Unproved proposition or a named object defined in an EARLIER item file, that item's module), then \`namespace Halbeisen\` ... \`end Halbeisen\`.
${RELATED
  ? `- A Related Result is NOT proved: state each claim it makes as \`def RelatedResult.<descriptive_name> : Prop := <statement>\` (kind "related_result"). Docstring starts "Halbeisen, Related Result ${it.id.slice(3)}." then a paraphrase. Notions the glossary lacks and that only this Related Result uses may be defined in this file, each preceded by a line \`-- LOCAL DEF\` (kind "local_def"). Claims that are open problems or literature pointers are not stated (flag kind deferred_part).`
  : `- Turn every in-scope claim of the item into its own \`theorem\` with proof \`by sorry\` (proofs are a later stage). Docstring starts "Halbeisen ${it.id}." then a one-sentence paraphrase. Claims listed in the item's deferred_parts are NOT stated (mention them in the module docstring as not formalized, with the class).
- proof_status is "${it.proof_status}". ${it.proof_status === 'cited_without_proof' ? 'The book gives no proof and cites the literature: state each such claim as `def Cited.<descriptive_name> : Prop := <statement>` (kind "cited"), docstring "Halbeisen ' + it.id + ' (cited, not proved in the book). ..." — never as a theorem or axiom.' : 'State claims as theorems. If a claim needs a result the book only cites without proof, take that Cited proposition (from an earlier item file) as an explicit hypothesis (DECISIONS section 5).'}`}
- Names: Mathlib-style descriptive names in namespace Halbeisen, unlikely to clash; check with \`grep -rn "<name>" ${LT}/Halbeisen\` that no other file declares the same name.
- State exactly what the book states (DECISIONS S1): same quantifiers, hypotheses and conclusion, through the glossary; do not generalise, weaken or strengthen, do not add hypotheses "to be safe". The only allowed addition is the obvious hypothesis for a degenerate case the book ignores (S3): flag it (kind hypothesis_added) and mention it in the docstring.
- If the book's words admit two readings that give different statements, choose the one the book's proof and later use support and flag it (kind reading_choice, naming both readings). If you believe the book's sentence is false or garbled as written, state its literal reading, and flag kind suspected_erratum with at least two candidate intended readings; the reviewer decides (DECISIONS E1).
- Docstrings and comments are in your own words (never the book's sentences) and obey DECISIONS H5 (the audit scans them): none of the banned words, not the word sorry, and no line starting with the word "axiom".
- Use glossary definitions; never redefine a glossary concept. A construction that only this item's statement needs may be defined in the file after a line \`-- LOCAL DEF\` (flag kind local_def). A notion the glossary lacks goes in glossary_gaps.
4. Compile: \`${CHECK(it)}\`. Fix until it prints CHECK OK (sorry warnings are allowed at this stage; nothing else). Then run \`${OVERLAP(it)}\`: it must print OVERLAP OK; reword any comment or docstring it reports. Edit only ${PATH(it)}.
5. Write ${ST(it, 'translate')} with the object you return. If ${PATH(it)} and ${ST(it, 'translate')} already exist and the compile check prints CHECK OK, return the contents of ${ST(it, 'translate')} without redoing anything.`

const BT_SCHEMA = { type: 'object', properties: { readings: { type: 'array', items: { type: 'object', properties: {
  name: { type: 'string' },
  meaning: { type: 'string', description: 'what the declaration states, in precise plain mathematics: every hypothesis, quantifier and the conclusion, glossary notions unfolded' } }, required: ['name', 'meaning'] } } }, required: ['readings'] }

const BACKTRANSLATE = it => `Read the Lean file ${PATH(it)} and say precisely, in plain mathematical English, what each declaration in it states: every hypothesis, every quantifier and its range and order, the exact conclusion, and for a def the proposition it denotes.
To understand the names it uses, read the glossary Lean files ${GLOSS_LEAN} and the glossary docs ${GLOSS_DOCS} (use their "Reads as" lines and Conventions), and grep ${MATHLIB} for Mathlib definitions. Unfold glossary definitions into ordinary mathematics (say "x \\ y is finite", not "AlmostSubset"; say "every n-element subset of H has the same colour", and say explicitly whether H is required to be infinite). Be literal: if the Lean says ≤ on filters, say what that means in Mathlib's order; if a colouring is a total function, say so; if a claim is about a specific locally defined object, say which object.
Describe only what the Lean says. Ignore the docstrings' claims. Do not open anything under ${HB}/items, ${HB}/transcription or ${HB}/pages. Write ${ST(it, 'backtranslate')} with the object you return.`

const CMP_SCHEMA = { type: 'object', properties: {
  faithful: { type: 'boolean', description: 'true iff the Lean declarations together state exactly the in-scope claims of the book item' },
  confident: { type: 'boolean', description: 'false if you could not settle some point (a reading you could not decide, a notion you could not unfold, an image you could not read)' },
  problems: { type: 'array', items: { type: 'string' }, description: 'each concrete mismatch, naming the declaration: missing claim, missing/extra hypothesis, wrong quantifier or order, weaker/stronger, wrong object, a dropped condition not restored, a witness reduced to an existential, a trivially true or false statement, transcription error seen on the image' },
  dropped_checked: { type: 'array', items: { type: 'string' }, description: 'for each use of a listed condition-dropping notion: "declaration: notion: restored | not needed (why) | MISSING"' },
  probe: { type: 'string', description: 'one line per declaration: the degenerate witnesses tried and the outcome' },
}, required: ['faithful', 'confident', 'problems', 'dropped_checked', 'probe'] }

const COMPARE = (it, bt) => `${CONTEXT}

Check whether a Lean formalization says exactly what the book says.
The book item: run \`${SHOW(it)}\`, and look at the page image(s) ${IMGS(it)} — the transcription may have lost decorations (stars, bars, tildes, exponents, Fraktur letters); if the image differs from the transcription, the image is right.
An independent reader who had not seen the book described the Lean file ${PATH(it)} as follows:
${(bt && bt.readings ? bt.readings : []).map(r => `- ${r.name}: ${r.meaning}`).join('\n') || '(no reading was produced: read the Lean file yourself)'}

${CONVENTIONS}
Conventions recorded in DECISIONS.md (section 1, S2, S3) and in the glossary docs' Conventions are intended and are NOT mismatches. Claims in the item's deferred_parts are intentionally not stated.${RELATED ? ' This is a Related Result: it is stated as a Prop definition, not proved; that is intended.' : ''}
Report a problem for: a claim of the item that no declaration states; a missing or extra hypothesis (including one added "to be safe"); a wrong quantifier, range or order of quantifiers; a different conclusion; a statement weaker or stronger than the book's; a claim about a specific named object stated about some other or merely existing object; a Cited claim stated as a theorem or the reverse.
Two checks you must do explicitly, because a text-against-text comparison misses them:
(a) Dropped conditions: for EVERY use of a notion listed above as dropping a condition, decide whether the book relies on the condition at that place and whether the Lean restores it; record each in dropped_checked. An unrestored condition the book relies on is a problem.
(b) Degenerate-witness probe: for each declaration, try the trivial objects — the empty set, a singleton, a constant or non-injective sequence, 0 or 1 for a number, a zero coordinate, r = 0 or n = 0 — and ask whether one of them makes the statement true for a trivial reason the book did not intend, or false. Either is a problem (name the witness). Record what you tried in probe.
Also report a bare existential where the book exhibits a specific witness (DECISIONS S7). Open ${PATH(it)} if a reading is unclear. Set confident = false if any point stayed unsettled. Write ${ST(it, 'compare')} with the object you return.`

const FIX_SCHEMA = { type: 'object', properties: {
  outcome: { type: 'string', enum: ['fixed', 'already_faithful', 'needs_review'] },
  compiles: { type: 'boolean' },
  changes: { type: 'array', items: { type: 'object', properties: {
    declaration: { type: 'string' }, old: { type: 'string', description: 'old statement (signature and type)' }, new: { type: 'string' }, problem: { type: 'string', description: 'which reported problem this addresses' } }, required: ['declaration', 'old', 'new', 'problem'] } },
  notes: { type: 'string' },
}, required: ['outcome', 'compiles', 'changes', 'notes'] }

const FIX = (it, cmp) => `${CONTEXT}

A checker judged the Lean file ${PATH(it)} for ${it.id} unfaithful to the book. Item: \`${SHOW(it)}\`; page image(s): ${IMGS(it)}. Rules: ${HB}/pipeline/DECISIONS.md (sections 1, 5, 6, 7 — read S5 carefully), glossary ${GLOSS_LEAN} and docs ${GLOSS_DOCS}.

${CONVENTIONS}

The checker reported:
${cmp.problems.map(p => `- ${p}`).join('\n')}

For each problem decide, against the page image and the glossary, whether the checker is right. You may change ONLY what a correct problem names. You may add a hypothesis only if the problem says the BOOK has it and the Lean lacks it (restoring a dropped condition listed above is such a case); never add one because it seems safer or would make a proof easier; never rename a declaration, never edit a glossary file or any other file. Keep proofs \`sorry\`. Record each change with the old and new statement. Compile with \`${CHECK(it)}\` until CHECK OK, then run \`${OVERLAP(it)}\` until OVERLAP OK (reword reported comments).
Use needs_review for a genuine ambiguity in the book that a convention decision should settle, or a suspected erratum (explain in notes). Write ${ST(it, 'fix')} with the object you return.`

const RV_SCHEMA = { type: 'object', properties: {
  verdict: { type: 'string', enum: ['accept', 'corrected', 'reverted_fix', 'suspected_erratum', 'needs_coordinator'] },
  compiles: { type: 'boolean', description: 'for suspected_erratum (file deleted): true' },
  changes: { type: 'array', items: { type: 'string' }, description: 'each edit you made: declaration, old -> new, why' },
  decision_log: { type: 'array', items: { type: 'object', properties: { item: { type: 'string' }, kind: { type: 'string', enum: ['degenerate_case', 'convention', 'erratum', 'statement_choice', 'glossary_gap'] }, text: { type: 'string' } }, required: ['item', 'kind', 'text'] } },
  erratum: { type: 'object', description: 'only with verdict suspected_erratum (and also filled when you repair an erratum under E1)', properties: {
    book_says: { type: 'string', description: 'the book\'s claim, paraphrased in your own words' },
    problem: { type: 'string', description: 'why it is false or garbled as written, with a checked counterexample if any' },
    readings: { type: 'array', items: { type: 'string' }, description: 'at least two candidate intended readings, each with your plausibility judgement' },
    why_unclear: { type: 'string', description: 'why no single reading can be chosen, or which other item a repair would duplicate' } },
    required: ['book_says', 'problem', 'readings', 'why_unclear'] },
  notes: { type: 'string' },
}, required: ['verdict', 'compiles', 'changes', 'decision_log', 'notes'] }

const REVIEW = (it, r, reasons) => `${CONTEXT}

You are the statement gate for ${it.id} (Chapter ${args.chapter}). It was sent to you because: ${reasons.join('; ')}. Fixer changes are the main source of new statement errors (an earlier run's fixer habitually added hypotheses the book's notions already contained); comparators miss dropped definitional conditions, witnesses reduced to existentials, and statements that are trivially true or false. Decide whether ${PATH(it)} now states exactly the book's in-scope claims.

Evidence: item \`${SHOW(it)}\`; page image(s) ${IMGS(it)} (the authority over the transcription); rules ${HB}/pipeline/DECISIONS.md (sections 1, 3 C1, 5, 7, 8 E1); glossary ${GLOSS_LEAN}, docs ${GLOSS_DOCS}.
${DROPPED_TEXT}
${WITNESS}
Pipeline record so far:
- translator flags: ${JSON.stringify((r.tr && r.tr.flags) || [])}; compiles: ${r.tr ? r.tr.compiles : 'unknown'}
- blind reading: ${JSON.stringify((r.bt && r.bt.readings) || [])}
- comparator: ${JSON.stringify(r.cmp || null)}
- fixer: ${JSON.stringify(r.fix || null)}

Check each declaration against the image: hypotheses, quantifiers, conclusion, the named objects used, Cited versus theorem, every use of a condition-dropping notion, explicit witnesses, degenerate-case hypotheses (S3: allowed only when the literal statement is false in a case the book ignores; log each), and that no fixer change added a hypothesis the book does not have. Correct the file if needed (you are its only writer now), keep proofs sorry${RELATED ? ' (Related Results are Prop definitions)' : ''}, compile with \`${CHECK(it)}\` until CHECK OK, and run \`${OVERLAP(it)}\` until OVERLAP OK.
Errata (DECISIONS E1, read it): if you believe the book's statement is false or garbled as written, FIRST write down at least two candidate intended readings (consider the cited literature and standard variants of the notions, e.g. hereditary or "completely" versions). Formalise a repair only if exactly one reading is plausible AND the repaired statement does not coincide with another item's statement (grep the chapter's Lean files; \`cd ${HB} && python3 scripts/hb_dedupe.py\` reports duplicate statements): then log an erratum with a counterexample you have checked and fill "erratum". Otherwise do NOT formalise any repair: delete ${PATH(it)} (rm), return verdict suspected_erratum with the "erratum" object filled (compiles = true), and the coordinator reclassifies the item and lists it for the owner.
Return decision_log entries for everything worth recording. Write ${ST(it, 'review')} with the object you return.`

// Why an item goes to the Opus gate (DECISIONS S8). Routine notes (conventions, LOCAL DEFs, deferred parts) and
// glossary-gap notes never trigger it by themselves.
const reviewReasons = (r, it) => {
  const out = []
  if (!r.tr || !r.tr.compiles) out.push('the file did not compile')
  if (r.fix) out.push(`the fixer ran (outcome ${r.fix.outcome})`)
  if (r.cmp && !r.cmp.faithful && !r.fix) out.push('the comparator judged it unfaithful')
  if (r.cmp && r.cmp.confident === false) out.push('the comparator was not confident')
  const kinds = [...new Set(((r.tr && r.tr.flags) || []).map(f => (f && f.kind) || 'note').filter(k => REVIEW_FLAG_KINDS.includes(k)))]
  if (kinds.length) out.push(`translator flagged ${kinds.join(', ')}`)
  if (!out.length && sampled(it.id)) out.push(`deterministic sample (1 in ${SAMPLE_EVERY} of the unflagged items)`)
  return out
}

phase('Translate')
const results = await pipeline(args.items,
  it => agent(TRANSLATE(it), { label: `tr ${it.id}`, phase: 'Translate', model: 'haiku', schema: TR_SCHEMA }).then(tr => ({ tr })),
  (r, it) => (!r.tr || r.tr.status === 'no_claim') ? r :
    agent(BACKTRANSLATE(it), { label: `bt ${it.id}`, phase: 'Back-translate', model: 'haiku', schema: BT_SCHEMA }).then(bt => ({ ...r, bt })),
  (r, it) => (!r.tr || r.tr.status === 'no_claim') ? r :
    agent(COMPARE(it, r.bt), { label: `cmp ${it.id}`, phase: 'Compare', model: 'haiku', schema: CMP_SCHEMA }).then(cmp => ({ ...r, cmp })),
  (r, it) => (!r.cmp || r.cmp.faithful) ? r :
    agent(FIX(it, r.cmp), { label: `fix ${it.id}`, phase: 'Fix', model: 'haiku', schema: FIX_SCHEMA }).then(fix => ({ ...r, fix })),
  (r, it) => {
    if (r.tr && r.tr.status === 'no_claim') return r
    const reasons = reviewReasons(r, it)
    if (!reasons.length) return r
    return agent(REVIEW(it, r, reasons), { label: `review ${it.id}`, phase: 'Review', model: 'opus', schema: RV_SCHEMA }).then(review => ({ ...r, reasons, review }))
  },
)

const norm = s => String(s || '').toLowerCase().replace(/[^a-z0-9 ]+/g, ' ').replace(/\s+/g, ' ').trim().replace(/s$/, '')
const out = args.items.map((it, i) => {
  const r = results[i]
  if (!r || !r.tr) return { id: it.id, file: fileOf(it.id), failed: true }
  const erratum = r.review && r.review.verdict === 'suspected_erratum'
  const compiles = erratum ? true : r.review ? r.review.compiles : r.fix ? r.fix.compiles : r.tr.compiles
  return { id: it.id, file: erratum ? null : fileOf(it.id), status: r.tr.status,
    decls: (r.tr.declarations || []).map(d => `${d.kind}:${d.name}`),
    faithful_first_time: r.cmp ? r.cmp.faithful : null,
    comparator_confident: r.cmp ? r.cmp.confident !== false : null,
    fixer: r.fix ? r.fix.outcome : null, fixer_changes: r.fix ? r.fix.changes.length : 0,
    review: r.review ? r.review.verdict : null, review_reasons: r.reasons || [],
    decision_log: r.review ? r.review.decision_log : [],
    glossary_gaps: (r.tr.glossary_gaps || []).map(g => typeof g === 'string' ? { notion: g, handled: 'unknown', note: '' } : g),
    compiles }
})
// Glossary gaps aggregated by notion: a notion asked for by two or more items should go into the glossary.
const gaps = {}
for (const o of out) for (const g of (o.glossary_gaps || [])) {
  const k = norm(g.notion)
  if (!k) continue
  gaps[k] = gaps[k] || { notion: g.notion, items: [], handled: [] }
  if (!gaps[k].items.includes(o.id)) gaps[k].items.push(o.id)
  gaps[k].handled.push(`${o.id}: ${g.handled}`)
}
const gapList = Object.values(gaps).sort((a, b) => b.items.length - a.items.length || a.notion.localeCompare(b.notion))
const by = k => out.filter(o => o[k]).length
return {
  chapter: args.chapter, mode: RELATED ? 'related' : 'items', items: out.length,
  failed: out.filter(o => o.failed).map(o => o.id),
  not_compiling: out.filter(o => !o.failed && !o.compiles).map(o => o.id),
  no_claim: out.filter(o => o.status === 'no_claim').map(o => o.id),
  faithful_first_time: out.filter(o => o.faithful_first_time === true).length,
  fixed: by('fixer'), reviewed: by('review'),
  review_reasons: out.filter(o => o.review).map(o => `${o.id}: ${o.review_reasons.join('; ')}`),
  sampled_reviews: out.filter(o => o.review && o.review_reasons.some(x => x.startsWith('deterministic sample'))).map(o => `${o.id}: ${o.review}`),
  suspected_errata: out.filter(o => o.review === 'suspected_erratum').map(o => o.id),
  needs_coordinator: out.filter(o => o.review === 'needs_coordinator').map(o => o.id),
  glossary_gaps_recurring: gapList.filter(g => g.items.length >= 2),
  glossary_gaps_single: gapList.filter(g => g.items.length < 2).map(g => `${g.notion} (${g.handled.join(', ')})`),
  // Per-item details are in status/statements/<id>/*.json and DECISIONS-LOG.md; only the corrected / erratum
  // decisions are returned here (kept short on purpose: the coordinator reads this value).
  corrected: out.filter(o => o.review === 'corrected').map(o => ({ id: o.id, why: (o.decision_log || []).filter(d => d.kind === 'erratum' || d.kind === 'degenerate_case' || d.kind === 'statement_correction').map(d => String(d.text).slice(0, 300)).slice(0, 2) })),
  next: 'python3 scripts/hb_items.py merge --chapter N (only if suspected_errata is non-empty); python3 scripts/hb_wire.py && python3 scripts/hb_dedupe.py && python3 scripts/hb_overlap.py && scripts/check_all.sh --allow-sorry; then python3 scripts/hb_log.py',
}
