---
name: Cozero subsets dense in open sets on a graph
kind: general
concerns: {properties: [cozero-complemented, normal, p-space, baire, metrizable]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.dense_cozero
---
## Statement

Let $D$ be a $T_1$ Baire P-space in which every nowhere dense
set has a clopen neighbourhood inside every prescribed open
neighbourhood. Let $Y$ be a nonempty second-countable metrizable
space without isolated points. Let $X\subseteq D\times Y$ be a
graph with every colour occurring over every nonempty base open
set. Then each open $U\subseteq X$ contains a cozero subset dense
in $U$.

## Proof

Write $U$ as the union of traces of countably many open rectangles
$H_n\times K_n$, grouping basic rectangles by a countable vertical
base. Let $E$ be the union of all the boundaries of the $H_n$.
Its complement is open by the P-space property and dense by Baire.
Over $D\setminus E$ we can replace each $H_n$ by its closure
without changing the traces there.

On the projections of points of $X$ over $E$, the graph gives one
colour per point. Use a [locally constant extension](locally-constant-extension-nowhere-dense.md)
$f:D\to Y$ of this assignment. This is possible since $|Y|\le\mathfrak c$
by second countability and Hausdorffness. The set
$$
B=\{(d,y)\in X:y\ne f(d)\}
$$
is open and $F_\sigma$ by metrizability of $Y$. It is dense in $X$.
Indeed, any nonempty open subset disjoint from $B$ could be shrunk
to a nonempty one projecting to a single colour by local constancy.
But vertical projection is open because every colour is dense,
and $Y$ has no isolated point.

Now $U\cap B$ is dense in $U$ and equals the intersection of $B$
with the union of the traces of $\overline{H_n}\times K_n$.
This is an $F_\sigma$ set since the $K_n$ are open in a metrizable
space. It is open, so [normality makes it cozero](normal-open-fsigma-cozero.md).
Here the graph is [completely normal](graph-over-baire-p-space-completely-normal.md). $\blacksquare$
