---
name: A connected grid of coordinate fibres
kind: general
status: lean
lean: TopologyByExample.ThinDeletion.grid
concerns:
  properties: [connected]
---
## Statement

Let $U\subseteq X$ and $V\subseteq Y$ be
[connected](../properties/connected.md). For nonempty
$A\subseteq U$ and $B\subseteq V$ the grid
$$
   (A\times V)\cup(U\times B)
$$
is connected.

## Proof

Fix $(a,b)\in A\times B$. For any $(x,y)$ on the grid with
$x\in A$, the two connected fibres $\{x\}\times V$ and
$U\times\{b\}$ meet at $(x,b)$. Their union is connected,
lies in the grid and contains both $(x,y)$ and $(a,b)$.
If $y\in B$, use $U\times\{y\}$ and $\{a\}\times V$ instead.
Thus in any separation of the grid every point must be on
the side containing $(a,b)$. $\blacksquare$
