---
name: 'Labels giving $\alpha_2$ are countably perfectly meagre'
kind: general
concerns:
  properties: [alpha-2]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.countably_perfectly_meagre
---
## Statement

Suppose the compactified [Ψ-space](../families/psi-spaces/index.md)
of the branches of $T\subseteq 2^{\mathbb N}$ has
[$\alpha_2$](../properties/alpha-2.md). Given any countable
family of subspaces $P_i\subseteq 2^{\mathbb N}$ without isolated
points, there are increasing closed sets $K_j$ covering $T$
such that, for the **same** $F=\bigcup_j K_j$, each $F\cap P_i$ is
[meagre](../glossary/meagre-and-nowhere-dense.md) in $P_i$.

## Proof

We first show that for any countably many infinite sets
$S_n\subseteq 2^{\mathbb N}$ there are increasing closed sets
$K_j$ covering $T$ with $S_n\setminus K_j$ infinite for each $n,j$.

Choose a cluster point $y_n$ of $S_n$. For each $x\in S_n$ distinct
from $y_n$ use its shortest initial segment incompatible with $y_n$.
These nodes form an infinite antichain since differences occur
at unbounded levels. Every path visits at most one member. The
[closed cover criterion](alpha-branch-hulls.md) applied to these
rows gives closed sets $K_j$ missing infinitely many of their
cylinders in each row. The corresponding points of $S_n$ outside
$K_j$ are all distinct.

If all the $P_i$ are empty, take each $K_j$ equal to Cantor space.
Otherwise list as $S_n$ all nonempty intersections of the $P_i$
with basic cylinders, repeating sets if needed. Each intersection
is infinite since the $P_i$ have no isolated points. Thus
$K_j\cap P_i$ has empty interior in $P_i$ and is relatively
closed. This makes $F\cap P_i$ meagre in $P_i$. $\blacksquare$

The restriction to countably many perfect sets is called
*countable perfect meagreness*. In particular $T$ cannot
contain a nonempty perfect set, since such a set is
[completely metrizable and Baire](completely-metrizable-implies-baire.md),
hence [not meagre in itself](baire-nonempty-implies-second-category.md).

For $T=2^{\mathbb N}$ this proves that the
[present-path test](alpha-branch-two.md) fails even though the
missing-path test holds vacuously.

The Cohen trace hypothesis gives [a cardinal bound for $\alpha_2$](alpha-interval-compact.md)
and [another for pseudonormality of the puncture](alpha-interval-puncture.md).
