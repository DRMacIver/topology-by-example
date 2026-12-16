---
name: Uniquely homogeneous cut-point spaces of each uncountable size
kind: general
concerns: {properties: [uniquely-homogeneous, cut-point-space, countable-sets-closed, weakly-lindelof, density-at-most-c, closed-discrete-continuum]}
status: lean
lean: TopologyByExample.LargeBlockTrees.tree_results
---
## Statement

Let $A$ have uncountable cardinality $\kappa$. On the free group
$G$ with generators $a_i$ for $i\in A$, give the star
$$
s_g(*)=g,\qquad s_g(i)=ga_i
$$
at each $g$ the same [block topology](uncountable-hyperconnected-block.md)
on $P=A\sqcup\{*\}$. Declare a set open if its trace on every
star is open.

The resulting space is a [uniquely homogeneous](../properties/uniquely-homogeneous.md)
[cut-point space](../properties/cut-point-space.md) in which every
[countable subset is closed](../properties/countable-sets-closed.md).
Its cardinality and density are $\kappa$, and it has a closed
discrete subset of size $\kappa$. It fails to be
[weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

The reduced words give $|G|=\kappa$. Countable sets meet each star
in a closed set. The argument for [countably many generators](hyperconnected-block-tree.md)
applies without change. The stars are hyperconnected and join up
along the generator steps, so $G$ is connected. For $j\in G$ put
$D_j(z)=i$ if the reduced word for $j^{-1}z$ begins with $a_i$,
and $D_j(z)=*$ otherwise. This coordinate is the identity on the
star at $j$ in its given parametrisation, and constant on each other
star. Deleting $j$ separates the vertices whose $D_j$ is $*$ from
the others. Both parts are open on every star, since singletons
are closed in the block.

To determine the homeomorphisms, use the [coordinate argument](block-tree-translations.md).
The $D_j$ separate vertices and for $j\ne k$ satisfy
$$
D_j(z)=D_j(k)\quad\text{or}\quad D_k(z)=D_k(j).
$$
For a homeomorphism $h$ and a fixed $g$, every $D_j h s_g$ is
[constant or the identity](uncountable-hyperconnected-block.md).
At least one is the identity by separation. There cannot be two,
by taking a parameter outside the two values on the right of the
equalities. If $j$ gives the identity then all the other coordinates
are constant with values $D_k(j)$, as seen by taking a parameter
different from $D_j(k)$. Consequently $h s_g=s_j$, so
$h(ga_i)=h(g)a_i$. Thus $h$ is a left translation. Every left
translation preserves the star coordinates and is a homeomorphism,
and exactly one takes a given vertex to any specified vertex.

Write $p_i=a_i^{-1}$. The open sets
$$
U_i=\{z:D_{p_i}(z)\ne i\}
$$
contain $p_i$ and are pairwise disjoint by the coordinate alternative,
since $D_{p_i}(p_j)=i$ for $j\ne i$. Thus every dense set has size
$\kappa$. The $p_i$ meet any star in at most one point. Indeed, a
star containing both $p_i$ and $p_j$ for distinct indices would have
to be centred at both, since both corresponding coordinates change.
Hence every subset of $\{p_i:i\in A\}$ is closed.

Complete the $U_i$ to a cover by adjoining
$$
V=\{z:D_{p_i}(z)\ne *\text{ for every }i\}.
$$
On each star at most one of these coordinates varies, so the trace
of $V$ is empty, the whole star, or the star minus its centre.
In particular $V$ is open. For each $i$ let $q_i=p_i^2$. The open
set $\{z:D_{q_i}(z)\ne i\}$ contains $q_i$ and lies in $U_i\setminus V$.
Indeed $D_{q_i}(p_i)=i$ and $D_{p_i}(q_i)=*$, so the coordinate
alternative forces $D_{p_i}(z)=*$ there. Thus a subfamily with dense
union must include every $U_i$. $\blacksquare$
