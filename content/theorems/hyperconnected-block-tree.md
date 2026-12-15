---
name: Trees of hyperconnected blocks are cut-point spaces
kind: general
concerns: {properties: [cut-point-space, hyperconnected]}
status: lean
lean: TopologyByExample.BlockTrees.cut
---
## Statement

Let $G$ be the free group on generators $a_n$ for $n\in\mathbb N$.
Choose any function $c:G\to\mathbb N$. Form the star at each $g\in G$
by giving
$$
s_g(0)=g,\qquad s_g(n+1)=ga_n
$$
the topology of the [hyperconnected block](../spaces/few-maps-limits/results/blocks.md)
$B_{c(g)}$. On $G$ declare a set open when its trace on every star is
open there. The resulting space is a
[cut-point space](../properties/cut-point-space.md).

## Proof

A clopen set containing a vertex contains every star through it,
by hyperconnectedness. Since multiplication by a generator or its
inverse joins two members of a star, any nonempty clopen set contains
every vertex. Thus the space is connected.

For $j\in G$, define $D_j(z)$ to be $n+1$ if the reduced word for
$j^{-1}z$ starts with $a_n$, and $0$ if the word is empty or begins
with an inverse. This gives the coordinate on the star at $j$.
On every other star it is constant. Indeed, appending $a_n$ to a
nonempty reduced word preserves its first letter except when the word
is just $a_n^{-1}$, in which case both coordinates are zero.
Consequently $D_j$ is continuous into $B_{c(j)}$. In particular the
stars have the stated subspace topologies.

Delete $j$. The vertices with nonzero $D_j$ form an open set by the
[$T_1$ property of the blocks](../spaces/few-maps-limits/t1.md).
The remaining vertices also form an open set. They miss the star at
$j$ and meet every other star in the empty set, the entire star or
the star minus one point. Both parts are nonempty, containing $ja_0$
and $ja_0^{-1}$ respectively. $\blacksquare$
