---
name: Perfectly normal spaces are R₀
kind: implication
hypotheses: [perfectly-normal]
conclusion: r0
status: lean
lean: TopologyByExample.r0Space_of_perfectlyNormalSpace
cross_ids:
  pi-base: [T000256, T000289]
---
## Statement

Every [perfectly normal](../properties/perfectly-normal.md) space is
[R₀](../properties/r0.md).

## Proof

Let $x \in \overline{\{y\}}$. The closed set $\overline{\{x\}}$ is a $G_\delta$ set,
$\overline{\{x\}} = \bigcap_n W_n$ with each $W_n$ open. Each $W_n$ is an open
set containing $x$, and $x \in \overline{\{y\}}$, so $y \in W_n$. Hence
$y \in \bigcap_n W_n = \overline{\{x\}}$. $\blacksquare$

Only the fact that closed sets are $G_\delta$ sets was used.
