---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.KModifiedMiller.functionallyHausdorffSpace
lean_proof: TopologyByExample.S2MillerRefinements.KModifiedMiller.functionallyHausdorffSpace required_pos_ch
---
## Proof

The identity map $\iota : M_K \to M$ is a continuous injection into the metrizable (hence functionally Hausdorff) space $M$. Given distinct points $x, y \in M_K$, there exists a continuous function $f : M \to [0, 1]$ with $f(\iota(x)) = 0$ and $f(\iota(y)) = 1$, and $f \circ \iota : M_K \to [0, 1]$ is continuous and separates $x$ from $y$. $\blacksquare$
