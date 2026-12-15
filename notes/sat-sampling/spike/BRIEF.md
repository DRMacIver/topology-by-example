# Brief: settle a cluster of unwitnessed property combinations (spike)

Repository: a formalised "Counterexamples in Topology". Each property has a page
`content/properties/<id>.md` (read the definition there: definitions here are sometimes non-standard,
and the page is authoritative); each space a directory `content/spaces/<id>/`; theorems are in
`content/theorems/`.

You are given a cluster of **combinations** of property values. For each, no recorded space has it and
no recorded theorem forbids it, and the existing data suggests it may be impossible (many spaces
have all but one of the values, and all of them fail the last). We expect most of these to be settled
by a short argument or a standard example. For each combination decide, in ZFC:

- **impossible**: give a complete informal proof (a mathematician should be able to check it line by
  line). State the theorem in its most general natural form: drop hypotheses that are not needed, and
  say which smaller sub-combination is already impossible if one is.
- **space**: describe a space having the combination and prove each property value in the combination.
  Prefer a space already in `content/spaces/` whose missing value you can prove; otherwise a standard
  or new construction. Also list any other properties of the space you can easily settle.
- **consistent only / independent**: if it needs or contradicts extra axioms, say exactly what you can
  prove.
- **open**: after a real attempt, say what you tried, where it breaks, and what you found in your
  memory of the literature (do not claim a question is open in the literature unless you know it is).

A cluster usually has one underlying fact; find it and state it once, then say how each combination
follows. Favour the strongest statements: for a theorem the fewest hypotheses, for an example the one
that covers the most combinations.

Tools (run from the repository root; read-only, do not edit anything outside your result file, no git
commands, no builds):

    uv run python work/sat-sampling/sample.py query cech-complete hemicompact not-locally-compact

prints, for a combination, whether it is consistent with the recorded theorems, and the recorded
spaces having all but one literal (with the last opposite, or unknown). `grep -rl` over
`content/theorems/` finds recorded theorems about a property.

Write your result to the file named in your task **as you go** (after each combination is settled,
not at the end). End the file with a fenced ```json block: a list of objects
`{"literals": {"<property-id>": true|false, ...}, "verdict": "impossible"|"space"|"independent"|"open",
"statement": "<one-sentence theorem or space name>", "confidence": "high"|"medium"|"low"}`,
one per settled statement (use the minimal combination for a theorem, the full known profile for a
space). Your final message should be a five-line summary only.

## Round 2 additions

- `work/sat-sampling/ROUND1.md` lists the theorems, spaces and open questions the previous round
  established (informally); you may use them. The `query` tool already counts those spaces (ids
  starting `ledger:`) and those theorems.
- Cheap constructions that settled many combinations last round, worth trying first for any
  combination that does not force a separation axiom: the product with the two-point indiscrete
  space, the closed extension (add a point whose only neighbourhood is the whole space), the open
  extension / wedge with the Sierpiński space, sums and products of two recorded spaces.
- A claim supported only by a literature citation is not accepted: prove it in the file, or mark
  the combination "open" and say which cited statement would settle it. Do not call a result new.
- If a witness or theorem needs an axiom beyond ZFC, use verdict "independent" and say exactly
  what ZFC proves.
