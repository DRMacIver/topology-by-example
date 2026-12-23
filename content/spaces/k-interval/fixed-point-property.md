---
value: true
status: lean
lean: TopologyByExample.KInterval.fixedPointProperty
---
Let $f : I_K \to I_K$ be continuous. The identity map $c : I_K \to \mathbb{R}$ is continuous because the K-topology is finer than the Euclidean topology, so the composite $c \circ f : I_K \to \mathbb{R}$ is continuous for the K-topology. As shown in the proof that $I_K$ is [pseudocompact](pseudocompact.md), $c \circ f$ is also continuous for the Euclidean topology on $[-2, 2]$. Viewed as a continuous self-map of the usual compact interval $[-2, 2]$, it has a fixed point $y \in [-2, 2]$ by the intermediate value theorem. Then $f(y) = y$, so $I_K$ has the fixed-point property. $\blacksquare$
