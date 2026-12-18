---
name: "The order of a topological group with a cut point"
kind: general
concerns: {properties: [has-cut-point, admits-topological-group-structure, submetrizable]}
status: lean
lean: TopologyByExample.CutGroups.coarser
---
## Statement

If $G$ is a [topological group](../properties/admits-topological-group-structure.md)
with a [cut point](../properties/has-cut-point.md), then
it admits a coarser topology homeomorphic to the real line.
Equivalently, there is a continuous bijection $G\to\mathbb R$.

## Proof

*The two sides.* Every point is a cut point by translation, so $G$
is [$T_0$](cut-point-space-implies-t0.md) and therefore [Hausdorff](t0-admits-group-implies-t2.md).
Write $G\setminus\{1\}=U\sqcup V$ as the union of two disjoint
nonempty open sets. Call either member of any such separation a side.
For each side $A$, the set $A\cup\{1\}$ is connected. Indeed, if it
were separated, the part missing $1$ would be clopen in $G$.

For $x$ on a side $A$ and $y$ on a side $B$, if $x^{-1}\notin B$
then $xy\in A$. The translate $x(B\cup\{1\})$ is connected, contains
$x$ and misses $1$. Similarly $xy\in B$ if $y^{-1}\notin A$.

Inversion interchanges $U,V$. Otherwise, after interchanging their
names if needed, $W=U\cap U^{-1}$ is nonempty. It is a side, with
complement $V\cup V^{-1}$ in the punctured group. Take $x\in W$
and $y\in V$. Then $x^{-1}\in W$ and $y^{-1}\notin W$, so $xy$
lies in both $W$ and $V$, a contradiction.

*The order.* The translate argument now gives $UU\subseteq U$.
Moreover $U$ is invariant under conjugation because the conjugates
of a nonidentity element form a connected set missing $1$. Thus
$x<y$ if $x^{-1}y\in U$ defines a linear order invariant under
left and right translation. Its strict inequality relation is open
in $G\times G$, so the order topology is coarser and connected.

*Separability of the order topology.* For $b>1$ the powers $b^n$
are unbounded above. Otherwise they have a supremum $u$ by connectedness
of the order topology, and $ub^{-1}<u$ is already an upper bound.
Fix $a>1$. For each $n\geq1$ the map $x\mapsto x^n$, continuous
from the given topology to the order topology, takes $1$ to $1$ and
$a$ to a point at least $a$. It therefore takes some $b_n>1$ to $a$.

Given $1\le x<y$, choose $n$ so that $(x^{-1}y)^n>a$. Invariance
of the order gives $b_n<x^{-1}y$. The first power of $b_n$ above
$x$ is at most $xb_n<y$. Together with their inverses, these powers
form a countable dense set. Translations are order automorphisms, so
the [homogeneous connected separable order](connected-separable-lots-homogeneous-nontrivial-characterisation.md)
is homeomorphic to the real line. The identity from the given topology
to this order topology is the desired continuous bijection, after
composing with that homeomorphism. $\blacksquare$
