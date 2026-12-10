---
name: De la Vega's theorem on compact homogeneous spaces of countable tightness
kind: general
status: lean
lean: TopologyByExample.OpenProblemTheorems.deLaVega_compact_t2_homogeneous_countablyTight_card_le_continuum
concerns:
  properties: [compact, t2, homogeneous, countable-tightness, cardinality-at-most-c]
---
## Statement

Every [compact](../properties/compact.md), [Hausdorff](../properties/t2.md), [homogeneous](../properties/homogeneous.md) space of [countable tightness](../properties/countable-tightness.md) has [cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

If $X$ is empty the bound is trivial; otherwise fix $x_0 \in X$. Because $X$ is compact Hausdorff and countably tight, there exists a closed $G_\delta$ subset containing $x_0$ that lies in the closure of a countable subset. Using homogeneity to transport such closed $G_\delta$ sets across a transfinite closing-off construction of length $\omega_1$ produces a dense subset $D \subseteq X$ of cardinality at most $\mathfrak{c}$. By homogeneity and countable tightness, every point of $X$ is determined by its trace on a countable subfamily of closed $G_\delta$ sets built from $D$, yielding $|X| \le \mathfrak{c}$. $\blacksquare$
