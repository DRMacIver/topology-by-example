# Referee instructions

You are refereeing mathematics in this repository (work from the repository root; read-only apart
from your report; no git commands, no builds).

The result file named in your task contains claimed theorems and examples in general topology, with
informal proofs, ending in a JSON list of claims. Check every claim line by line as a sceptical
referee.

- Property definitions are in `content/properties/<id>.md` and are authoritative (they are sometimes
  non-standard, and usually carry no separation axioms): check each proof against the definition on
  the page, not the textbook one.
- Where a claim leans on a recorded theorem or a recorded space value (`content/theorems/`,
  `content/spaces/<id>/`), open it and confirm it says what is claimed. Results in
  `work/sat-sampling/ROUND1.md` may be used as established.
- For each claimed example (new constructions included: check they are well defined), verify every
  property value asserted in the JSON, and say which axioms beyond ZFC each claim needs.
- Flag any step that rests on a literature citation rather than a proof in the file; if you can
  supply the missing proof yourself, do so and mark the claim "repaired".
- Try to break each theorem with small or non-Hausdorff counterexamples (indiscrete, finite,
  cofinite, particular-point spaces) before accepting it.
- Claims with verdict "open" or "independent" need no checking of that status, but check any partial
  theorem stated in them.

Write your report next to the result file with the suffix `.check.md` (for `X.md`, `X.check.md`), as
you go: for each JSON claim, "confirmed", "confirmed with repair" (give the repair) or
"wrong/unproved" (say exactly where). End with a fenced ```json list of
`{"index": <position in the original JSON list>, "verdict": "confirmed"|"repaired"|"rejected",
"note": "...", "zfc": true|false}` covering every index; "zfc" is false if the claim needs any axiom
beyond ZFC; use "rejected" for a claim you could not verify or whose only support is a citation you
could not replace with a proof. Final message: a five-line summary only.
