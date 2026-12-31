---
name: 'Open sets in a split Luzin refinement fill their projected closures'
kind: general
concerns:
  properties: [nodec, baire, countable-sets-closed]
status: lean
lean: TopologyByExample.SplitLuzin.closure_gap
---
## Statement

Let $S$ be a Luzin subset of the real line, so $S$ is uncountable
and meets every meagre subset of $\mathbb R$ countably. Let
$p:T(S)\to\mathbb R$ be the label map on the
[split refinement](split-line-omega-covers.md). For every open
$U\subseteq T(S)$ the set
$$
p^{-1}(\overline{p(U)})\setminus U
$$
is countable.

## Proof

At each $x\in U$ take an ordinary open one-sided interval $I_x$
abutting $p(x)$ for which $p^{-1}(I_x)\setminus U$ is countable.
Write $W=\bigcup_{x\in U}I_x$. The real line has a countable base,
so countably many of these intervals already cover $W$. Hence
$p^{-1}(W)\setminus U$ is countable.

Since $p(U)\subseteq\overline W$, the only other points to consider
lie over the boundary of $W$. That boundary is nowhere dense. It
meets $S$ countably, and each fibre has two points. $\blacksquare$
