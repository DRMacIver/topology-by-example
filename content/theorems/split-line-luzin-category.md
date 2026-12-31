---
name: 'Every meagre subset of a split Luzin refinement is countable'
kind: general
concerns:
  properties: [baire, nodec, countable-sets-closed]
status: lean
lean: TopologyByExample.SplitLuzin.meagre
---
## Statement

Let $S$ be a Luzin subset of the real line, so $S$ is uncountable
and meets every meagre subset of $\mathbb R$ countably. Then every
meagre subset of the [split refinement](split-line-omega-covers.md)
$T(S)$ is countable.

## Proof

Suppose $D$ is nowhere dense and put $U=T(S)\setminus\overline D$.
The continuous label map $p$ sends the dense set $U$ to a dense subset
of $S$. Thus $D$ is contained in
$p^{-1}(\overline{p(U)})\setminus U$, which is countable by the
[projection formula](split-line-luzin-closures.md). A countable
union of such sets is still countable. $\blacksquare$
