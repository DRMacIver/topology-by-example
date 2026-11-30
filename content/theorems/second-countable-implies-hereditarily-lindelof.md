---
name: Second countable spaces are hereditarily Lindelöf
kind: implication
hypotheses: [second-countable]
conclusion: hereditarily-lindelof
status: lean
lean: instance
cross_ids:
  mathlib: SecondCountableTopology.toHereditarilyLindelof
references:
  - {source: willard, locator: "16E", note: "second countable spaces are hereditarily Lindelöf"}
---
## Statement

Every [second countable](../properties/second-countable.md) space is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Every subspace of a second countable space is second countable, by the theorem
that [subspaces of second countable spaces are second countable](subspace-second-countable.md),
and [second countable spaces are Lindelöf](second-countable-implies-lindelof.md).
$\blacksquare$
