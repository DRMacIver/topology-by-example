---
name: Compact connected Hausdorff strongly locally homogeneous spaces are strongly 2-homogeneous
kind: implication
hypotheses: [connected, compact, t2, strongly-locally-homogeneous]
conclusion: strongly-2-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_of_compact
---
## Statement

Every compact connected Hausdorff [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

If $X$ has at most one point, there are no pairs of distinct points to consider.
Otherwise we first find a point whose removal leaves $X$ connected.

*Complements of components.* If $D$ is a component of $X \setminus \{x\}$,
then $X \setminus D$ is connected. Indeed, suppose it has a separation into
two nonempty sets $A,B$ with $x \in A$. Then $D \cup B$ is connected.
Otherwise, in a separation of $D \cup B$, the side missing $D$ would be
contained in $B$. It would be separated from $A$ as well as from the other
side, giving a separation of $X$. But $D \cup B$ misses $x$ and strictly
contains $D$, contradicting maximality of the component.

*Ordering points by separation.* Fix $a \in X$. For $x \ne a$, let $C_x$
be the component of $a$ in $X \setminus \{x\}$, and put $C_a=\emptyset$.
Write $F_x=X \setminus C_x$ and define $x \preceq y$ to mean $y \in F_x$.
This relation is reflexive and $a \preceq x$ for all $x$.

Suppose $x \preceq y$ with $x \ne y$. Let $D$ be the component of $y$ in
$X \setminus \{x\}$. Then $D$ misses $a$, so its connected complement contains
$a$ and $x$ but misses $y$. Thus $X \setminus D \subseteq C_y$. In particular
$x \notin F_y$ and $F_y \subseteq D$. Since $D$ is closed in
$X \setminus \{x\}$ and disjoint from $C_x$,
$$
\overline{F_y} \subseteq \overline D \subseteq D \cup \{x\} \subseteq F_x.
$$
This proves antisymmetry and transitivity.

*A maximal point.* Every nonempty chain without a greatest element has an
upper bound. Indeed, the sets $\overline{F_x}$ for $x$ in the chain are nested
and nonempty, so compactness gives a point $b$ common to them all. For each
$x$ in the chain, take a strictly larger $y$ in it. Then
$b \in \overline{F_y} \subseteq F_x$, as required. By Zorn's lemma there
is a maximal point $m$. Since $a$ is least and $X$ has at least two points,
$m \ne a$. We have $F_m=\{m\}$, so $X \setminus \{m\}=C_m$ is connected.

*Moving ordered pairs.* Strong local homogeneity gives
[open orbits](slh-implies-open-orbits.md), so connectedness gives
[homogeneity](open-orbits-connected-implies-homogeneous.md). Hence the
complement of every point is connected. Given pairs $(x_1,x_2)$ and
$(y_1,y_2)$ of distinct points, first choose a homeomorphism $f$ sending
$x_1$ to $y_1$. On the open set $X \setminus \{y_1\}$ the homeomorphisms
fixing $y_1$ have open orbits, since each point has a neighbourhood within
this set on which homeomorphisms fixing its exterior act transitively.
These orbits partition a connected set, so there is only one. Thus some
homeomorphism $g$ fixing $y_1$ sends $f(x_2)$ to $y_2$, and $g \circ f$
carries the first pair to the second. $\blacksquare$
