---
name: Persistence of a limiting direction along an arc
kind: general
concerns:
  properties: [contractible, t2, path-connected]
  spaces: [circle]
status: lean
lean: TopologyByExample.ContinuumArcs.propagates
---
## Statement

Let $X$ be a [contractible](../properties/contractible.md)
[Hausdorff](../properties/t2.md) space containing no
[circle](../spaces/circle/index.md), and let $D(x)$ be the
[limiting set of the arcs](contractible-limiting-arcs.md) $[x,y]$ as
$y$ approaches $x$. If $z\in D(x)$ and $t\in[x,z]$, then $z\in D(t)$.

## Proof

Fix open neighbourhoods $U$ of $t$ and $V$ of $z$. By
[lower semicontinuity of arcs](no-circle-arc-hit.md) there are neighbourhoods
$A$ of $x$ and $B$ of $z$ such that every arc joining $A$ to $B$ meets $U$.
Take $y\in A$ and $w\in[x,y]\cap B\cap V$, using $z\in D(x)$.

The union $[x,t]\cup[t,y]$ contains $[x,y]$, since it contains a path
from $x$ to $y$. Choose $a$ among $x,y$ with $w\in[a,t]$. Both choices
belong to $A$, so there is an $s\in[a,w]\cap U$. In the order of
$[a,t]$ we have $a,s,w,t$ in that order, allowing equalities. Thus
$w\in[t,s]\cap V$. The neighbourhoods were arbitrary, giving $z\in D(t)$.
$\blacksquare$
