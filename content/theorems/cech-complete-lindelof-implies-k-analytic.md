---
name: Lindelöf Čech-complete spaces are K-analytic
kind: implication
hypotheses: [cech-complete, lindelof]
conclusion: k-analytic
status: lean
lean: TopologyByExample.CompactlyAnalytic.of_cechComplete_lindelof
---
## Statement

Every [Lindelöf](../properties/lindelof.md),
[Čech-complete](../properties/cech-complete.md) space is
[K-analytic](../properties/k-analytic.md).

## Proof

Such a space [embeds as a closed subspace](lindelof-cech-complete-embedding.md)
of $\mathbb R^{\mathbb N}\times[0,1]^J$ for some set $J$. The first
factor is [Polish](../properties/polish.md), the second is compact,
and [Polish](polish-implies-k-analytic.md) and
[σ-compact](sigma-compact-implies-k-analytic.md) spaces are K-analytic.
K-analyticity passes to [products of two spaces](product-k-analytic.md)
and to [closed subspaces](k-analytic-closed-subspaces.md). $\blacksquare$
