---
name: 'Avoiding countably many basic sets'
order: 4
status: lean
lean: TopologyByExample.OrdinalPatches.System.fresh
---
## Statement

Every countable subfamily of the [base of cuts](base.md)
misses a nonempty member of the base.

## Proof

Each member is [countable](compact-subsets.md). The union of
countably many members is therefore
[bounded above](../../../spaces/omega-one/results/countable-sets-bounded.md)
by some $\beta$. For $\alpha>\beta$ the cut
$K_\alpha\cap(\beta,\alpha]$ contains $\alpha$ and misses the union. $\blacksquare$
