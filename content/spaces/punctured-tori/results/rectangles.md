---
name: Connected punctured neighbourhoods on the torus
order: 2
status: lean
lean: TopologyByExample.PuncturedTori.torus_basis
---
## Statement

At each point $p=(x,y)$ of the [torus](../../torus/index.md)
there is a basis of open neighbourhoods $W$ with
$W\setminus\{p\}$ preconnected.

## Proof

Take rectangles $U\times V$ of open arcs about $x$ and $y$.
Fix $a\in U\setminus\{x\}$ and $b\in V\setminus\{y\}$.
From $(s,t)$ in the punctured rectangle with $s\ne x$ one can move
to $(s,b)$ and then to $(a,b)$ along coordinate arcs avoiding $p$.
If $s=x$ then $t\ne y$, so go via $(a,t)$ instead. $\blacksquare$
