---
name: A separable space with a discrete subspace of cardinality at least the continuum is not completely normal
kind: general
status: lean
lean: TopologyByExample.not_completelyNormalSpace_of_continuum_le_mk
concerns:
  properties: [completely-normal, separable]
---
## Statement

Let $X$ be a [separable](../properties/separable.md) space with a subset $S$ that
is discrete as a subspace and has $|S| \ge \mathfrak{c}$. Then $X$ is not
[completely normal](../properties/completely-normal.md).

## Proof

If $X$ were completely normal, then
$2^{|S|} \le \mathfrak{c} \le |S|$, by the theorem that
[in a separable completely normal space every discrete subspace has at most continuum many subsets](jones-lemma-completely-normal-separable.md),
contradicting Cantor's theorem $|S| < 2^{|S|}$. $\blacksquare$
