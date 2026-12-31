---
name: Pseudoradial spaces with unique sequential limits exclude $\beta\mathbb N$
kind: implication
hypotheses: [pseudoradial, unique-sequential-limits]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.RadialMore.Pseudo.no_beta_of_uniqueSequentialLimits
---
## Statement

No [pseudoradial](../properties/pseudoradial.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

In such a space [countably compact subsets are sequentially compact](pseudoradial-us-countably-compact-subsets.md).
The space $\beta\mathbb N$ is [compact](../spaces/stone-cech-naturals/compact.md)
and [fails sequential compactness](../spaces/stone-cech-naturals/sequentially-compact.md).
$\blacksquare$
