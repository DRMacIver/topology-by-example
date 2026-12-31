---
name: 'Under $\mathsf{MA}(\aleph_1)$, $k_1$-Hausdorff spaces of countable spread and pointwise countable type have $G_\delta$ points'
kind: implication
hypotheses: [countable-spread, k1-hausdorff, pointwise-countable-type]
conclusion: gdelta-points
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.points
lean_proof: "@TopologyByExample.AlphaSpread.points X t h1 h2 a1 h3"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md) space of
[countable spread](../properties/countable-spread.md) and
[pointwise countable type](../properties/pointwise-countable-type.md)
has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Take a compact set $K$ through $x$ with a countable outer base of
open sets. The intersection of the base is $K$, since
[singletons are closed](k1-hausdorff-implies-kc-space.md) and the
complement of each point outside $K$ contains $K$.

The subspace $K$ is Hausdorff and of countable spread, hence
[first countable](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md).
A countable neighbourhood base at $x$ in $K$ has intersection $\{x\}$.
Lift its members to open sets in the ambient space and intersect
further with the outer base to obtain $\{x\}$. $\blacksquare$
