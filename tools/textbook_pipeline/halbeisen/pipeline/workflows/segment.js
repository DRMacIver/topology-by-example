export const meta = {
  name: 'halbeisen-segment',
  description: 'Haiku segments one chapter of the Halbeisen transcription into classified items (per page chunk), a Haiku checker finds missed items and misclassifications, and Opus reviews the whole chapter classification',
  whenToUse: 'Stage 2 of the Halbeisen pipeline. args from scripts/hb_worklist.py segment --chapter N',
  phases: [
    { title: 'Segment', detail: 'one Haiku per chunk of pages -> items/chNN/chunkK.json', model: 'haiku' },
    { title: 'Check', detail: 'independent Haiku per chunk: missed items, ids, classes -> items/chNN/chunkK.missing.json', model: 'haiku' },
    { title: 'Review', detail: 'Opus reviews the classification of the whole chapter -> items/chNN.review.json', model: 'opus' },
  ],
}

// args: { root, chapter: int, title: string, first: int, last: int,
//         chunks: [{k: int, first: int, last: int}], rr_first: int|null (first Related Result number expected, if known) }
// Chunk k owns the items whose statement (or defining sentence, or Related Result header) STARTS on a page in
// [first, last]; it reads one page beyond `last` (if inside the chapter) to finish items that run over.
// Compact args (hb_worklist.py --compact): chunks arrive as `ck`: [[k, first, last], ...]; expanded here in place.
if (args && Array.isArray(args.ck) && !args.chunks) args.chunks = args.ck.map(([k, first, last]) => ({ k, first, last }))
if (!args || !args.root || !args.chapter || !Array.isArray(args.chunks)) throw new Error('args must be {root, chapter, title, first, last, chunks, rr_first}')
const HB = `${args.root}/work/halbeisen`
const NN = String(args.chapter).padStart(2, '0')
const pad = n => String(n).padStart(3, '0')
const ch = args.chapter
const pagesOf = c => { const o = []; for (let p = c.first; p <= Math.min(c.last + 1, args.last); p++) o.push(p); return o }
const CHUNK = c => `${HB}/items/ch${NN}/chunk${c.k}.json`
const MISSING = c => `${HB}/items/ch${NN}/chunk${c.k}.missing.json`
const REVIEW = `${HB}/items/ch${NN}.review.json`

const CONTEXT = `Context: these are private, local working files (git-ignored) for the book owner's Lean 4 + Mathlib formalization of Halbeisen's *Combinatorial Set Theory* (3rd ed.). The item files hold verbatim text from the transcription and are never published.`

const BOOK = `How this book is organised (use it to find items):
- Results are headed "Theorem ${ch}.n", "Lemma ${ch}.n", "Proposition ${ch}.n", "Corollary ${ch}.n", "Fact ${ch}.n": ONE shared counter per chapter starting at 0 (so ${ch}.0 is the first result of the chapter, of whatever kind). Proofs end with ⊣.
- Definitions are almost all UNNUMBERED, made in running prose: a term in bold being defined ("is called", "we say that", "is said to be", "let ... denote"), or a small-capital header such as "Definition of 𝔡." or "Definition.". Each defined concept is an item.
- Unnumbered statements are common: a claim made and proved (or left to the reader) in prose, an example with a definite claim, a principle displayed in a box (e.g. an axiom like MA(κ)), or a well-known theorem restated without number. Each is an item of kind "statement" or "example".
- "Claim n." inside a proof belongs to that proof (it is not an item).
- The chapter ends with Notes (history; no items unless a definite mathematical claim is made there), Related Results (numbered GLOBALLY across the book, transcribed as "**RR n.** *title.*" or, often, just as a numbered paragraph "n. *Title.*" under the "Related Results" heading; either way EACH NUMBERED PARAGRAPH of that section is ONE item of kind "related_result" with id "RR.n" holding the whole paragraph, and the sentences and definitions inside it are NOT separate items) and References (no items).`

const SCHEMA_DOC = `Each item is a JSON object with exactly these keys (see section 9 of ${HB}/pipeline/DECISIONS.md):
- id: numbered results "${ch}.n"; unnumbered definitions "${ch}.D.<slug>"; unnumbered statements/examples "${ch}.S.<slug>"; Related Results "RR.<n>" with the book's global number. <slug>: lower-case ascii letters, digits, underscores, starting with a letter, descriptive and unique in the chapter (e.g. "${ch}.D.almost_homogeneous", "${ch}.S.ramsey_original").
- kind: theorem | lemma | proposition | corollary | fact | definition | notation | statement | example | remark | related_result
- title: the result's name if it has one, else ""
- pages: PDF page indices the item spans (statement and proof)
- statement: VERBATIM text of the statement / defining sentence(s) / Related Result from the transcription (Markdown+LaTeX)
- proof: VERBATIM proof text, or ""
- proof_status: given | none_needed (definitions, notation) | left_to_reader | omitted_as_obvious | cited_without_proof (the book cites the literature or says the proof is beyond its scope, and gives none) | proved_later (the book defers the proof to a later chapter)
- cited_source: what is cited for cited_without_proof / proved_later, else ""
- defines: terms or notations the item introduces
- refs: every result, chapter, Related Result or condition referred to, as written ("Theorem 4.0", "Proposition 8.9", "Chapter 18", "Related Result 0", "König's Lemma")
- class, class_reason, deferred_parts: the classification of section 3 of DECISIONS.md (class_reason is "" for IN_SCOPE and RR_IN_SCOPE; deferred_parts lists the claims of a mixed item that are not in scope, each {claim, class, reason}, else []). Never assign DEFERRED_ERRATUM yourself (only the chapter reviewer does): if a claim looks false or contradicts another item, classify it as usual and say so in "doubts" (segmenter) or "corrections" with field "note" (checker)
- rr_number: the integer number for a Related Result, else null
- chunk: the chunk number given below
- review: null`

const SEG = c => `${CONTEXT}

Segment pages ${c.first}-${c.last} of Chapter ${ch} ("${args.title}") into a list of classified items.

Read first: ${HB}/pipeline/DECISIONS.md sections 3 (classification, with worked examples from this book), 4 (item ids) and 9 (item schema).

${BOOK}

Read these transcription files in order: ${pagesOf(c).map(p => `${HB}/transcription/p${pad(p)}.md`).join(', ')}.
This chunk OWNS exactly the items whose statement, defining sentence or Related Result header STARTS on pages ${c.first}-${c.last}. The last file listed${c.last + 1 <= args.last ? ` (page ${c.last + 1})` : ''} is only for finishing an item that runs over the page boundary: take no item that starts there. An item that started on an earlier page belongs to the previous chunk: skip it even if its proof continues here.
${c.k === 1 ? '' : 'If a definition or statement continues from the previous page, skip it.'}
Produce one item for: every numbered result (with its proof); every concept defined in prose (one item per concept; a sentence defining a few closely related terms may be one item listing them in "defines"); every unnumbered statement or example that makes a definite mathematical claim (and the book's proof or sketch of it, verbatim); every Related Result${args.rr_first != null ? ` (this chapter's Related Results should start at number ${args.rr_first})` : ''}; every displayed principle or axiom (e.g. a choice principle or a form of Martin's Axiom: a definition item).
Classify every item by DECISIONS.md section 3. Read each claim as ordinary mathematics in ZFC with choice. Difficulty of formalisation is never a reason to defer. If an item mixes an in-scope claim with a claim about provability, models or choice, it is IN_SCOPE with the other claims in deferred_parts.

${SCHEMA_DOC}

Copy statement and proof text verbatim from the transcription; keep book order. If ${CHUNK(c)} already exists and is a JSON array whose items all have chunk = ${c.k}, do not redo the work: just return its summary. Otherwise write the JSON array to ${CHUNK(c)} (create the directory if needed) and check it parses (python3 -m json.tool ${CHUNK(c)} > /dev/null). Write no other file.

Return the summary.`

const SEG_SCHEMA = {
  type: 'object',
  properties: {
    items: { type: 'integer' },
    ids: { type: 'array', items: { type: 'string' } },
    by_class: { type: 'object', description: 'count of items per class', additionalProperties: { type: 'integer' } },
    rr_numbers: { type: 'array', items: { type: 'integer' } },
    doubts: { type: 'array', items: { type: 'string' }, description: 'ids whose class or boundaries you were unsure about, with a short reason' },
  },
  required: ['items', 'ids', 'by_class', 'rr_numbers', 'doubts'],
}

const CHECK = c => `${CONTEXT}

Check the segmentation of pages ${c.first}-${c.last} of Chapter ${ch} ("${args.title}"). Another agent wrote ${CHUNK(c)}; find what it missed or got wrong.

Read ${HB}/pipeline/DECISIONS.md sections 3, 4 and 9, then the transcription files ${pagesOf(c).map(p => `${HB}/transcription/p${pad(p)}.md`).join(', ')} (the chunk owns items that START on pages ${c.first}-${c.last}), then ${CHUNK(c)}.

${BOOK}

Look for: (1) numbered results not listed; (2) concepts defined in prose (bold terms) that no item defines; (3) unnumbered statements or examples with a definite mathematical claim that are missing; (4) Related Results missing or misnumbered; (5) items whose class contradicts section 3 (an IN_SCOPE claim marked deferred, a claim about models or provability marked IN_SCOPE, a "trivial under AC" ZF statement, a mixed item without deferred_parts); (6) proof_status errors: in particular "cited_without_proof" on a result the book actually proves or derives from earlier results here (a corollary that "follows from" something is given or omitted_as_obvious, not cited); (7) statement or proof text that is truncated or not verbatim; (8) malformed ids.

Write ${MISSING(c)} as a JSON object {"missing": [items in the same schema, chunk = ${c.k}], "corrections": [{"id": ..., "field": ..., "new_value": ..., "reason": ...}]} — empty lists if all is well. If ${MISSING(c)} already exists and parses, just return its summary. Write no other file.`

const CHECK_SCHEMA = {
  type: 'object',
  properties: {
    missing: { type: 'integer' },
    missing_ids: { type: 'array', items: { type: 'string' } },
    corrections: { type: 'integer' },
    class_corrections: { type: 'array', items: { type: 'string' }, description: '"id: OLD -> NEW" for each class correction' },
  },
  required: ['missing', 'missing_ids', 'corrections', 'class_corrections'],
}

const REVIEW_PROMPT = summaries => `${CONTEXT}

You are the classification gate for Chapter ${ch} ("${args.title}", PDF pages ${args.first}-${args.last}). A wrong class here propagates: an in-scope result wrongly deferred is never formalised; a statement about models wrongly kept in scope wastes translation and proof work. Haiku segmenters and checkers have produced, per chunk, an item file and a corrections file:
${args.chunks.map(c => `- ${CHUNK(c)} and ${MISSING(c)}`).join('\n')}
Their summaries: ${JSON.stringify(summaries)}

Read ${HB}/pipeline/DECISIONS.md sections 1, 3, 4, 5 and 9 carefully. Then review EVERY item of the chapter (items from the chunk files plus the "missing" items, with the checkers' corrections applied):
1. class and class_reason per section 3 (C0 test, C1 mixed items, C2 worked examples, C4 for Related Results). A DEFERRED_* reason must name a model, provability, forcing, consistency, or a choice-triviality ground of C0 (a)-(d); difficulty is never a reason. Check that no definite in-scope claim is hiding in a NO_FORMAL_CONTENT item and that deferred_parts of mixed items are complete.
2. proof_status, above all every "cited_without_proof" (these become Cited propositions taken as hypotheses, section 5) and every "proved_later" (does the later proof exist in an in-scope chapter?).
3. Ids: format, uniqueness, numbered results complete (the chapter's shared counter has no gaps), Related Result numbers contiguous${args.rr_first != null ? ` from ${args.rr_first}` : ''}; duplicates across chunk boundaries.
4. Definitions: each in-scope concept used by an in-scope item is defined by some item (here or in an earlier chapter).
5. Suspected errata (DECISIONS E1, read it): a claim that contradicts another item of the book (e.g. a remark in the Notes asserting the opposite of a result proved in the text), or is false or garbled as written. Do not guess the repair. Write down at least two candidate intended readings (consider the cited literature and standard variants of the notions, e.g. hereditary or "completely" versions) and judge each.
   - If exactly one reading is plausible AND its statement does not coincide with another item's claim: keep the class, and add a decision_log entry of kind "classification" starting "SUSPECTED ERRATUM" that gives the book's claim (paraphrased), the problem, every reading considered and the one to formalise; the statement stage formalises it under E1.
   - Otherwise (more than one plausible reading, or the repair would restate another item): override the item's class to DEFERRED_ERRATUM (RR_DEFERRED_ERRATUM for a Related Result) with class_reason "suspected erratum, intended meaning unclear", and override its field "erratum" with {"book_says": paraphrase, "problem": ..., "readings": [at least two, each with your plausibility judgement], "why_unclear": ...}. It gets no Lean file and is listed for the owner (reports/errata-for-owner.md). Add the same "SUSPECTED ERRATUM" decision_log entry.
When unsure what the book says, look at the page image ${HB}/pages/pNNN.png (NNN = the item's page, 3 digits); the transcription can be wrong.

Write ${REVIEW} as a JSON object:
{"overrides": [{"id", "field", "new_value", "reason"}],   // any field of any item, including class, class_reason, deferred_parts, proof_status, erratum, id (for renames)
 "drop": [{"id", "reason"}],                              // duplicates or non-items
 "add": [items in the schema of section 9],              // anything still missing
 "decision_log": [{"item", "kind": "classification", "text"}],  // borderline calls worth recording
 "notes": "..."}
If ${REVIEW} already exists and parses, just return its summary. Write no other file; do not edit the chunk files.`

const REVIEW_SCHEMA = {
  type: 'object',
  properties: {
    items_reviewed: { type: 'integer' },
    overrides: { type: 'integer' },
    class_changes: { type: 'array', items: { type: 'string' }, description: '"id: OLD -> NEW (reason)"' },
    dropped: { type: 'array', items: { type: 'string' } },
    added: { type: 'array', items: { type: 'string' } },
    by_class_after: { type: 'object', additionalProperties: { type: 'integer' } },
    concerns: { type: 'array', items: { type: 'string' } },
  },
  required: ['items_reviewed', 'overrides', 'class_changes', 'dropped', 'added', 'by_class_after', 'concerns'],
}

phase('Segment')
const per = await pipeline(args.chunks,
  c => agent(SEG(c), { label: `segment ch${ch} k${c.k}`, phase: 'Segment', model: 'haiku', schema: SEG_SCHEMA }),
  (s, c) => s ? agent(CHECK(c), { label: `check ch${ch} k${c.k}`, phase: 'Check', model: 'haiku', schema: CHECK_SCHEMA }).then(k => ({ k: c.k, seg: s, check: k })) : { k: c.k, seg: null, check: null },
)
const failed = args.chunks.filter((c, i) => !per[i] || !per[i].seg || !per[i].check).map(c => c.k)
if (failed.length) {
  log(`chunks failed: ${failed.join(', ')}; skipping the Opus review (rerun this workflow; finished chunks return immediately)`)
  return { chapter: ch, failed_chunks: failed, chunks: per }
}
// Barrier justified: the review needs every chunk of the chapter.
phase('Review')
const summaries = per.map(r => ({ k: r.k, items: r.seg.items, by_class: r.seg.by_class, rr: r.seg.rr_numbers, doubts: r.seg.doubts, missing: r.check.missing_ids, class_corrections: r.check.class_corrections }))
const review = await agent(REVIEW_PROMPT(summaries), { label: `review ch${ch}`, phase: 'Review', model: 'opus', schema: REVIEW_SCHEMA })
return {
  chapter: ch,
  failed_chunks: [],
  items_segmented: per.reduce((a, r) => a + r.seg.items, 0),
  missing_found: per.reduce((a, r) => a + r.check.missing, 0),
  // Kept short on purpose (the coordinator reads this value): the segmenters' doubts and the checker's
  // corrections are in items/chNN/chunkK*.json and were all seen by the Opus review.
  checker_class_corrections: per.reduce((a, r) => a + r.check.class_corrections.length, 0),
  segmenter_doubts: per.reduce((a, r) => a + r.seg.doubts.length, 0),
  review,
  next: `run: python3 scripts/hb_items.py merge --chapter ${ch}`,
}
