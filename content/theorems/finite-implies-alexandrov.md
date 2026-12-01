---
name: Finite spaces are Alexandrov
kind: implication
hypotheses: [finite]
conclusion: alexandrov
status: lean
lean: Finite.toAlexandrovDiscrete
---
## Statement

Every [finite](../properties/finite.md) space is [Alexandrov](../properties/alexandrov.md).

## Proof

A finite set has only finitely many subsets. Any intersection of open sets is
therefore the intersection of finitely many distinct open sets, and is open.
$\blacksquare$
