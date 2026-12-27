---
name: '$T_1$ $W$-spaces satisfy the $A$-space condition'
kind: general
concerns: {properties: [t1, w-space]}
status: lean
lean: TopologyByExample.DeterminingCover.game_a
---
## Statement

Every [$T_1$](../properties/t1.md) [$W$-space](../properties/w-space.md)
is an [$A$-space](determining-covers-finite.md).

## Proof

Fix $x$ and a decreasing sequence $(A_n)$ such that
$x\in\overline{A_n\setminus\{x\}}$ for each $n$. Play against a
winning neighbourhood strategy at $x$. At inning $n$ its move
meets $A_n\setminus\{x\}$, so choose a reply $x_n$ in that
intersection. The replies converge to $x$. The sets
$B_n=\{x_n\}\subseteq A_n$ are closed, while their union omits
its limit point $x$. $\blacksquare$
