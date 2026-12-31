---
name: 'Pseudoradial spaces with unique sequential limits omit $\beta\mathbb N$'
kind: implication
hypotheses: [pseudoradial, unique-sequential-limits]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.no_beta
---
## Statement

No [pseudoradial](../properties/pseudoradial.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

Every compact subspace is
[sequentially compact](pseudoradial-us-countably-compact-subsets.md).
The Stone–Čech compactification of the natural numbers
[fails this test](../spaces/stone-cech-naturals/sequentially-compact.md).
$\blacksquare$
