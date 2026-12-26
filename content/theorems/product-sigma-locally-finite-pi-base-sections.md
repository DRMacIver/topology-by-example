---
name: 'Taking countably many sections of a σ-locally finite $\pi$-base'
kind: general
concerns:
  properties: [sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_prod_of_somewhereDense
---
## Statement

Suppose $X\times Y$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
and there is a countable subset $D\subseteq Y$ whose closure has
nonempty interior. Then $X$ has a σ-locally finite $\pi$-base.

## Proof

For each $d\in D$ and each locally finite family take the sections
of its members along $x\mapsto(x,d)$ and discard empty sections.
These are locally finite families of open sets by continuity, and
there are only countably many families.

For nonempty open $U\subseteq X$ choose a member $V$ of the original
$\pi$-base inside $U\times\operatorname{int}\overline D$. Take
$(x,y)\in V$. The section $\{z:(x,z)\in V\}$ is a neighbourhood
of $y\in\overline D$, so contains some $d\in D$. The section of
$V$ at $d$ therefore contains $x$ and lies inside $U$. $\blacksquare$
