---
name: Retaining isolated cut points under replacement by indiscrete fibres
kind: general
concerns: {properties: [has-cut-point, has-isolated-point, has-closed-point]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.keep_isolated_cut
---
## Statement

Suppose $X$ has a [cut point](../properties/has-cut-point.md)
and all its cut points are isolated and nonclosed.
Give $Y$ [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
over $X$, retaining every nonclosed isolated point as a singleton
fibre. Then $Y$ has a cut point.

## Proof

Choose a cut point $x$ of $X$. Its fibre is a singleton. Deleting
this singleton leaves a space mapping continuously onto the disconnected
space $X\setminus\{x\}$, so the remaining space is disconnected.
Before deletion the space is connected, since its topology is induced
by a surjection onto $X$. $\blacksquare$
