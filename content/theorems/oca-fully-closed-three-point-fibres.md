---
name: 'Open colouring and fibres with at least three points'
kind: general
axioms: [oca]
concerns:
  properties: [regular-hausdorff, countable-spread, second-countable, t1]
status: lean
lean: TopologyByExample.FullyClosedMaps.countable_large
references:
- {source: kunen-2008-locally-connected-hl, locator: "Theorem 4.1, p. 7", note: "a related theorem on three-point fibres of maps from compact spaces, under a colouring axiom"}
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md). Its restriction
to subspaces of Baire space of size at most $\aleph_1$ suffices.

Let $f:X\to Y$ be a continuous closed map from a
[regular Hausdorff](../properties/regular-hausdorff.md) space of
[countable spread](../properties/countable-spread.md) to a
[second countable](../properties/second-countable.md)
[$T_1$](../properties/t1.md) space. Suppose that $f[A]\cap f[B]$ is
finite whenever $A,B\subseteq X$ are disjoint closed sets. Then only
countably many fibres have at least three points.

A continuous closed map with this finiteness property is called
*fully closed* here. For maps between compact Hausdorff spaces this
is the usual meaning of the term.

## Proof

Let $S$ index fibres $F_y=f^{-1}\{y\}$ of size at least three.
For $y\in S$ choose three distinct points $p_y^i$ of $F_y$ and
pairwise disjoint open neighbourhoods $U_y^i$ of these points.

Fix $i$. Put
$$
V_y^i=S\setminus f[X\setminus U_y^i].
$$
This is open in $S$, misses $y$, and contains precisely the
$z\in S$ with $F_z\subseteq U_y^i$. Join $y,z$ by an edge of
colour $i$ if $z\in V_y^i$ or $y\in V_z^i$.

Every independent set for this colour is countable. Indeed, choose
a closed neighbourhood $C_y$ of $p_y^i$ inside $U_y^i$. The set
$$
D_y=(f[C_y]\cap f[X\setminus U_y^i])\setminus\{y\}
$$
is finite. The open neighbourhood
$\operatorname{int} C_y\setminus f^{-1}[D_y]$ can meet another
fibre $F_z$ with $z\in S$ only if $z\in V_y^i$. Hence the chosen
points of an independent set form a discrete subspace of $X$.

As in the [open colouring argument for trivial fibres](oca-trivial-fibres.md),
record the relevant open sets in the codes for points. For a countable
basis $(B_n)$ of $S$, give $y$ digit $1$ at position $n$ if
$y\in B_n$, digit $2$ if $B_n\subseteq V_y^i$, and digit $0$
otherwise. This code is injective since $S$ is $T_1$. The relation
$z\in V_y^i$ is open on pairs of codes, witnessed by digits $2,1$
in the same position. The undirected edge relation is thus open too.

Every uncountable subset of $S$ contains an uncountable clique
of colour $i$. Apply open colouring to $\aleph_1$ of its codes.
A countable cover by independent sets is impossible.

If $S$ were uncountable, first pass to an uncountable clique
for colour $1$, then within it to one for colour $2$. Each pair
in this last set has used both possible directions of containment,
since $F_z$ can lie in at most one of the three disjoint $U_y^i$.
The set is therefore independent for colour $3$, a contradiction.
$\blacksquare$
