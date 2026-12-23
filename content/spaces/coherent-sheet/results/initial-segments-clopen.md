---
name: The initial segments are clopen
status: lean
lean: TopologyByExample.CoherentSheet.isClopen_segment
order: 2
---
## Statement

For every countable ordinal $\alpha$ the set $D_\alpha=\{e_\xi:\xi\le\alpha\}\cup A_\alpha$ is clopen.

## Proof

Let $0<\xi\le\alpha$. The set $F=A_\xi\setminus A_\alpha$ is [finite](sets-in-the-sheet.md), and $N(0,\xi,F)\subseteq D_\alpha$. The other points of $D_\alpha$ are isolated, so $D_\alpha$ is open.

For $\xi>\alpha$ the set $N(\alpha,\xi,\varnothing)$ is disjoint from $D_\alpha$. The set $A_\alpha$ meets every $B_\beta$ in a [finite](sets-in-the-sheet.md) set. Hence $V(A_\alpha)$ is a neighbourhood of $\infty$, and it is disjoint from $D_\alpha$. So $D_\alpha$ is closed. $\blacksquare$
