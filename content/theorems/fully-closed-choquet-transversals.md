---
name: 'Partial transversals of fully closed maps with compact image are strongly Choquet'
kind: general
concerns:
  properties: [strongly-choquet, compact, t2]
status: lean
lean: TopologyByExample.FullyClosedMaps.transversal
---
## Statement

Let $f:X\to Y$ be continuous from a compact Hausdorff space
to a Hausdorff space. Suppose $f$ is fully closed, meaning that
the images of any two disjoint closed sets have finite intersection.
Let $K\subseteq X$ be a *partial transversal*, meaning that it
meets each fibre in at most one point.
If $f[K]$ is compact, then $K$ is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

We show that each $p\in K$ has a neighbourhood basis in $K$
whose members have compact image. Given a neighbourhood of $p$
in $K$, take an open $O\subseteq X$ containing $p$ whose trace
lies inside that neighbourhood. Choose a closed neighbourhood
$A\subseteq O$ of $p$ in $X$. The set
$$
B=(f[A]\cap f[X\setminus O])\setminus\{f(p)\}
$$
is finite. Hence $A\setminus f^{-1}[B]$ still contains a closed
neighbourhood $C$ of $p$.

Use $V=K\cap f^{-1}[f[C]]$ as the new neighbourhood. It lies in
$O$. Indeed a point of $V$ outside $O$ would have image both in
$f[C]$ and in $f[X\setminus O]$, hence equal to $f(p)$ by the
choice of $C$. Injectivity on $K$ would identify it with $p$.
Also $f[V]=f[K]\cap f[C]$ is compact.

The second player can always reply with such a $V$ in the
neighbourhood version of the game. The images of the replies
are nested nonempty compact sets and have a common point.
Its unique preimage in $K$ belongs to every reply. $\blacksquare$
