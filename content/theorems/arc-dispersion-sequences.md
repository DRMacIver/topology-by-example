---
name: "Families of convergent sequences on a dispersion set distinguish endpoints"
kind: general
concerns:
  properties: [arc-connected, totally-disconnected, unique-sequential-limits]
status: lean
lean: TopologyByExample.ArcSize.injective
---
## Statement

Let $D$ be a dispersion set in an
[arc-connected](../properties/arc-connected.md) space $X$, meaning
that $X\setminus D$ is totally disconnected.
Two different points of $X$ have different families of sequences
in $D$ converging to them.

## Proof

Take an embedded arc $p:[0,1]\to X$ from $x$ to $y$ with $x\ne y$.
Every neighbourhood of $0$ meets $p^{-1}(D)$, for otherwise an
initial nondegenerate subinterval has connected image in $X\setminus D$.
Choose $t_n\to0$ in $p^{-1}(D)$. Then $p(t_n)\to x$. If the sequence
also converged to $y$ in $X$, it would do so in the arc. The continuous
inverse on that subspace would give $t_n\to1$, which is impossible. $\blacksquare$
