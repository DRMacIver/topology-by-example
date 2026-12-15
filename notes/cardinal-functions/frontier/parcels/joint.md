# Joint model

Read the feasibility report in ../joint.md. Try the ground D, then higher
Souslin forcings route. Everything here is a proposed proof and must be
checked. Preserve the exact definitions in the two forcing modules. Do
not substitute a weaker proposition or silently import an assumption.

* The first parcel (finite) fixes the shared interfaces with the other two
  workers, proves the cofinality and long decision-chain argument, including
  internal definability.
* The second parcel (subspaces) proves preservation of both D witnesses
  using this decision-chain result.
* The third parcel (bases) packages the three iterations with preservation
  and the faithful joint consistency statement. Check the other two proof
  strategies independently for correctness before relying on them.

Agree on the statements first. Work only under staging/cardinals for Lean
and work/cardinals/joint for per-parcel notebooks and scratch. Use the
isolated check.sh script with file names starting Joint. No full builds,
canonical edits, git operations or changes to the imported forcing modules.
Keep a notebook of any obstacles. Remove scratch assumptions before
handback and check standard axioms on the resulting declarations.

This brief was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
