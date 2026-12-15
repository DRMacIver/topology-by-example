"""Templates for :mod:`topology_by_example.sampling`: the solver brief for a cluster of sampled
combinations, and the referee instructions.

Generalised from the briefs of the first two sampling rounds (December 2026). The rules they
state are the project's: a citation alone is not a proof, anything beyond ZFC is marked, and no
result is called new.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
"""

from __future__ import annotations

SOLVER_BRIEF = """\
# Brief: settle a cluster of unwitnessed property combinations ({cluster_id})

Repository: a formalised and expanded *Counterexamples in Topology*. Each property has a page
`content/properties/<id>.md`: read the definition there (definitions here are sometimes
non-standard and usually carry no separation axiom; the page is authoritative). Each space is a
directory `content/spaces/<id>/`; theorems are in `content/theorems/`.

You are given a cluster of **combinations** of property values. For each one, no known space has
it (neither a recorded space nor a simple construction from recorded spaces: products, sums,
extensions, wedges, compactifications), no recorded theorem forbids it, and the data suggests it
may be impossible: the literals are each well populated, and few or no recorded spaces have all
but one of them with the last unknown. We expect most of them to be settled by a short argument
or a standard example. For each combination decide, in ZFC:

- **impossible**: give a complete informal proof (a mathematician should be able to check it line
  by line). State the theorem in its most general natural form: drop hypotheses that are not
  needed, and say which smaller sub-combination is already impossible if one is.
- **space**: describe a space having the combination and prove each property value in it. Prefer a
  space already in `content/spaces/` whose missing value you can prove; otherwise a standard or
  new construction. Also list any other properties of the space you can easily settle.
- **independent**: if a witness or a theorem needs an axiom beyond ZFC (CH, MA, PFA, V=L, large
  cardinals, ...), use this verdict and say exactly which axiom, and what ZFC alone proves.
- **open**: after a real attempt, say what you tried, where it breaks, and what you remember of
  the literature (do not claim a question is open in the literature unless you know it is).

Rules:

- A claim supported only by a literature citation is **not accepted**: prove it in the file, or mark
  the combination "open" and say which cited statement would settle it.
- Mark everything that needs an axiom beyond ZFC (verdict "independent").
- Never call a result new, and never claim that a question is open in the literature without
  knowing it.

## The cluster

{shared_text}

{members}

A cluster usually has one underlying fact: find it, state it once, then say how each combination
follows. Favour the strongest statements: for a theorem the fewest hypotheses, for an example the
one that covers the most combinations.

## Tools

Run from the repository root; read-only: do not edit anything outside your result file, no git
commands, no builds.

    {query_example}

prints, for a combination, whether it is consistent with the recorded theorems and the ledger of
earlier rounds, the known spaces having all of it, and those having all but one literal (with the
last opposite or unknown), recorded and constructed. `grep -rl` over `content/theorems/` finds
recorded theorems about a property. The ledger of earlier rounds (`{ledger}`, summarised in
`{ledger_md}` where present) lists checked theorems, spaces and open questions: you may use them;
the query tool already counts them (spaces with ids starting `ledger:`).

Cheap constructions that settle many combinations, worth trying first for one that does not
force a separation axiom: the product with the two-point indiscrete space, the closed extension
(add a point whose only neighbourhood is the whole space), the open extension or wedge with the
Sierpiński space, sums and products of two recorded spaces, one-point compactifications. The
tool has already tried these with the theorems recorded: a construction helps when you can prove
a value the recorded transfer theorems do not give.

## Result

Write your result to `{result}` **as you go** (after each combination is settled, not at the
end). End the file with a fenced ```json block: a list of objects
`{{"literals": {{"<property-id>": true|false, ...}}, "verdict": "impossible"|"space"|"independent"|"open",
"statement": "<one-sentence theorem or space name>", "confidence": "high"|"medium"|"low"}}`, one per
settled statement (the minimal combination for a theorem, the full known profile for a space).
Your final message should be a five-line summary only.
"""

REFEREE_BRIEF = """\
# Referee instructions

You are refereeing mathematics in this repository (work from the repository root; read-only apart
from your report; no git commands, no builds).

The result file named in your task contains claimed theorems and examples in general topology,
with informal proofs, ending in a JSON list of claims. Check every claim line by line as a
sceptical referee.

- Property definitions are in `content/properties/<id>.md` and are authoritative (they are
  sometimes non-standard, and usually carry no separation axioms): check each proof against the
  definition on the page, not the textbook one.
- Where a claim leans on a recorded theorem or a recorded space value (`content/theorems/`,
  `content/spaces/<id>/`), open it and confirm it says what is claimed. Checked results of earlier
  rounds (the ledger, `{ledger}`) may be used as established.
- For each claimed example (new constructions included: check they are well defined), verify every
  property value asserted in the JSON, and say which axioms beyond ZFC each claim needs.
- Flag any step that rests on a literature citation rather than a proof in the file; if you can
  supply the missing proof yourself, do so and mark the claim "repaired".
- Try to break each theorem with small or non-Hausdorff counterexamples (indiscrete, finite,
  cofinite, particular-point spaces) before accepting it.
- Claims with verdict "open" or "independent" need no checking of that status, but check any
  partial theorem stated in them.
- Do not call any result new.

Write your report next to the result file with the suffix `.check.md` (for `X.md`, `X.check.md`),
as you go: for each JSON claim, "confirmed", "confirmed with repair" (give the repair) or
"wrong/unproved" (say exactly where). End with a fenced ```json list of
`{{"index": <position in the original JSON list>, "verdict": "confirmed"|"repaired"|"rejected",
"note": "...", "zfc": true|false}}` covering every index; "zfc" is false if the claim needs any
axiom beyond ZFC; use "rejected" for a claim you could not verify or whose only support is a
citation you could not replace with a proof. Final message: a five-line summary only.

Once both files exist, the coordinator records the checked claims with

    uv run python -m topology_by_example.sampling ingest <result>.md
"""
