---
name: Homeomorphisms of a tree of hyperconnected blocks
kind: general
concerns: {properties: [rigid, uniquely-homogeneous]}
status: lean
lean: TopologyByExample.BlockTrees.translations
---
## Statement

Every homeomorphism $h$ of a
[tree of hyperconnected blocks](hyperconnected-block-tree.md) is a
left translation preserving the type function $c$.

## Proof

The coordinates $D_j$ separate vertices. If the reduced word from $z$
to $w$ starts with a generator, use $D_z$. If it starts with
$a_n^{-1}$, use $D_{za_n^{-1}}$. The coordinate of $z$ there is
$n+1$, whereas the remaining word cannot begin with $a_n$.

For $j\ne k$ every vertex $z$ satisfies
$$
D_j(z)=D_j(k)\quad\text{or}\quad D_k(z)=D_k(j).
$$
Indeed the assertion holds at $j$ and cannot change along a generator
step. Outside the stars at $j,k$ both coordinates stay fixed along
a step. On either of these stars one equality holds throughout.

Fix $g$. For each $j$ the map $D_j h s_g$ is a continuous map
between blocks, so is [constant or the identity](../spaces/few-maps-limits/results/blocks.md).
The identity is possible only when $c(g)=c(j)$. At least one of the
maps is nonconstant by separation. There cannot be two, since for
$j,k$ both giving the identity, an index larger than $D_j(k)$ and
$D_k(j)$ violates the displayed alternative.

Let $j$ be the unique nonconstant coordinate. For every $k\ne j$
the constant value of $D_k h s_g$ must be $D_k(j)$, by taking an
index greater than $D_j(k)$. Thus $h s_g=s_j$ in all coordinates.
Taking index zero gives $j=h(g)$ and $c(h(g))=c(g)$. The other indices
give $h(ga_n)=h(g)a_n$. This also holds for inverse steps and hence
$h(g)=h(1)g$ throughout. $\blacksquare$
