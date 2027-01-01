---
name: 'A proper $F_\sigma$ ideal containing every partial selector of a partition into finite blocks'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.block_ideal
---
## Statement

There are a proper [ideal](transversal-single-ideal.md) on
$\mathbb N$ containing the finite sets and a partition of
$\mathbb N$ into finite blocks such that the ideal contains every
set meeting each block at most once. The ideal can be taken to be
[$F_\sigma$](../glossary/g-delta-and-f-sigma-sets.md) when subsets
are identified with points of [Cantor space](../spaces/cantor-set/index.md)
by their characteristic functions.

## Proof

Fix a partition $(D_i)_{i\in\mathbb N}$ with $|D_i|=i+1$ and take
$$
 \mathrm{ED}_{\mathrm{fin}}
 =\{E\subseteq\mathbb N\mid
   \exists m\in\mathbb N\ \forall i,\ |E\cap D_i|\le m\}.
$$
A bound passes to subsets, and bounds add under unions. A finite
set has its cardinality as a bound. The whole of $\mathbb N$ fails
every proposed bound $m$ on block $D_m$. Every partial selector
has bound one.

For each $m$ the condition that $m$ is a bound is closed, since
a violation is witnessed by $m+1$ specified points of one block.
Taking the union over $m$ gives the $F_\sigma$ assertion.
$\blacksquare$

This ideal is also [tall](alpha-triple-tests.md). Every infinite
set meets infinitely many blocks, and taking one of its points
from each block it meets gives an infinite partial selector.
$\blacksquare$

For this same ideal, occurrence as the cofinite ideal of a converging
array [follows from $\mathfrak p=\mathfrak c$](alpha-row-blocks-optimal.md)
and [fails under the Cohen trace hypothesis](alpha-row-blocks-cohen.md).
