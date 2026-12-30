---
value: true
status: lean
lean: TopologyByExample.ClopenRefinement.ccc
lean_proof: TopologyByExample.ClopenRefinement.ccc TopologyByExample.OmegaOne
---
Let $\mathcal U$ be a family of pairwise disjoint nonempty open sets.
Choose a [cylinder](results/finite-prescriptions.md) inside each member.
Read its prescription as a basic open set of the full binary cube
$\{0,1\}^{M\sqcup J}$, using $M$ for the membership coordinates and
$J$ for the $T_j$.

These cube opens are nonempty and pairwise disjoint. Indeed, a common
point of two of them would make the prescriptions agree on every shared
coordinate. Their union would then be a finite prescription, which
[has a realisation in $X$](results/finite-prescriptions.md), contrary
to disjointness. The [product of separable spaces satisfies the countable
chain condition](../../theorems/products-separable-spaces-countable-chain-condition.md),
so $\mathcal U$ is countable. $\blacksquare$
