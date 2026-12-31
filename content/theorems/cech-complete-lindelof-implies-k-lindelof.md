---
name: 'Lindelöf Čech-complete spaces are $k$-Lindelöf'
kind: implication
hypotheses: [cech-complete, lindelof]
conclusion: k-lindelof
status: lean
lean: TopologyByExample.Alpha.Feathered.compact_covers
lean_proof: "@TopologyByExample.Alpha.Feathered.compact_covers X t h1 h2"
---
## Statement

Every [Čech-complete](../properties/cech-complete.md)
[Lindelöf](../properties/lindelof.md) space is
[$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

By the [closed embedding theorem](lindelof-cech-complete-embedding.md),
embed the space as a closed subspace of
$\mathbb R^{\mathbb N}\times[0,1]^J$ for some set $J$.
The first factor is second countable and hence
[$k$-Lindelöf](second-countable-implies-k-lindelof.md). The cube is
compact, so the [product](product-compact-k-cover-games.md) is
$k$-Lindelöf. The property passes to
[closed subspaces](closed-subspace-k-lindelof.md).
$\blacksquare$
