---
name: Separable countable dense homogeneous spaces are T₀
kind: implication
hypotheses: [separable, countable-dense-homogeneous]
conclusion: t0
status: lean
lean: TopologyByExample.separable_cdh_t0Space
---
## Statement

Every [separable](../properties/separable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space is [T₀](../properties/t0.md).

## Proof

Suppose $x$ and $y$ are distinct topologically indistinguishable points in a separable countable dense homogeneous space $X$, and fix a countable dense subset $D \subseteq X$. Choose one representative from each topological indistinguishability class that meets $D$, forming a subset $D_1 \subseteq D$. Because indistinguishable points belong to the same open sets, $D_1$ is still countable and dense, and $D_1$ contains at most one point from each indistinguishability class. Setting $D_2 = D_1 \cup \{x, y\}$ produces a countable dense subset containing two distinct indistinguishable points. Since every autohomeomorphism preserves topological indistinguishability, no autohomeomorphism can carry $D_1$ onto $D_2$, contradicting countable dense homogeneity. $\blacksquare$
