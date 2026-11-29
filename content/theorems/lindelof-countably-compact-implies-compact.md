---
name: Countably compact Lindelöf spaces are compact
kind: implication
hypotheses: [lindelof, countably-compact]
conclusion: compact
status: lean
lean: LindelofSpace.compactSpace
cross_ids:
  pi-base: [T000106]
---
## Statement

Every Lindelöf [countably compact](../properties/countably-compact.md) space is
compact.

## Proof

Let $\mathcal{U}$ be an open cover of the space. It has a countable subcover,
since the space is Lindelöf, and this countable open cover has a finite
subcover, since the space is countably compact. $\blacksquare$
