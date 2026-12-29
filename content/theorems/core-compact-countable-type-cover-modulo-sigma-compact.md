---
name: Countable subcovers up to a σ-compact set
kind: general
concerns:
  properties: [core-compact, countable-type, sigma-compact]
status: lean
lean: TopologyByExample.CoreCompactSpace.countable_cover_modulo_sigmaCompact
---
## Statement

Let $X$ be a [core-compact](../properties/core-compact.md) space of
[countable type](../properties/countable-type.md). Let $V\ll Z$
with $Z$ open. If a family $\mathcal O$ of open sets covers
$Z\setminus K$ for some [σ-compact](../properties/sigma-compact.md)
set $K\subseteq X$, there is a σ-compact set $L\subseteq X$ such
that countably many members of $\mathcal O$ cover $V\setminus L$.

## Proof

Write $K$ as a countable union of compact sets and enlarge each to
a compact set $A_n$ of countable character. Let $\mathcal B$ be the
union of countable open outer bases for the $A_n$. Let $L$ be the
union of their saturations, where the saturation of $A_n$ is the
intersection of all open sets containing $A_n$. This saturation is
compact, since any open cover of it has a finite subfamily covering
$A_n$ and the union of that subfamily contains the saturation.

[Interpolate](way-below-interpolation.md) an open $W$ with
$V\ll W\ll Z$. For every finite $\mathcal F\subseteq\mathcal B$
such that $\mathcal F\cup\mathcal O$ covers $W$, choose finitely
many members of $\mathcal O$ covering $V\setminus\bigcup\mathcal F$.
This is possible by $V\ll W$. The chosen members form a countable
family.

Given $y\in V\setminus L$, choose for each $A_n$ an outer base member
missing $y$. Together with $\mathcal O$ these cover $Z$. Since
$W\ll Z$, finitely many of these outer base members suffice along
with $\mathcal O$ to cover $W$. They form a family $\mathcal F$ as
above, and $y$ lies in a member chosen for this $\mathcal F$.
$\blacksquare$
