---
name: A countable compact witness for the limit of a linearly ordered net
kind: general
concerns:
  properties: [sigma-locally-finite-network, countable-fan-tightness, k1-space]
status: lean
lean: TopologyByExample.NetworkRadial.fan_compact_trace
---
## Statement

Suppose $X$ has [countable fan tightness](../properties/countable-fan-tightness.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Let $s$ be a net indexed by a nonempty linearly ordered set, with range
$R$ and limit $x$. There is a countable compact set $K$ containing $x$
such that $x\in\overline{K\cap R}$.

## Proof

If the index set has a countable cofinal subset, take a nondecreasing
cofinal sequence of indices. Its terms under $s$ converge to $x$, so
their range together with $x$ gives such a compact set.

Otherwise the [network lemma](network-fan-layers.md) gives a term $y$
and sets $A_n\subseteq R$ with $x\in\overline{A_n}$ for every $n$,
such that each neighbourhood of $y$ contains all but finitely many
$A_n$. Choose finite $B_n\subseteq A_n$ by countable fan tightness
so that $x\in\overline{\bigcup_n B_n}$. Put
$$
K=\{x,y\}\cup\bigcup_n B_n.
$$
This set is countable. In any open cover of $K$ a member containing
$y$ leaves only finitely many points to cover, so $K$ is compact.
Since $\bigcup_n B_n\subseteq K\cap R$, it has the required property.
$\blacksquare$
