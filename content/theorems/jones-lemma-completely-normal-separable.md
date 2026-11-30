---
name: In a separable completely normal space every discrete subspace has at most continuum many subsets
kind: general
status: lean
lean: TopologyByExample.two_pow_mk_le_continuum_of_completelyNormalSpace
concerns:
  properties: [completely-normal, separable]
---
## Statement

Let $X$ be a [separable](../properties/separable.md)
[completely normal](../properties/completely-normal.md) space and let
$S \subseteq X$ be discrete as a subspace. Then $2^{|S|} \le \mathfrak{c}$.

## Proof

Let $E$ be a countable dense subset of $X$. By
[Jones's lemma for completely normal spaces](jones-lemma-completely-normal.md),
$2^{|S|} \le 2^{|E|} \le 2^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
