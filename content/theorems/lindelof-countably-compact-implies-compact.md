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

An open cover has a countable subcover, because the space is Lindelöf, and
that countable open cover has a finite subcover, because the space is
countably compact. $\blacksquare$
