---
name: 'Countably many infinite sets and a countable tuple can be made dense along one free orbit of the shift'
kind: general
concerns:
  properties: [countable, baire, homogeneous, countable-pi-weight]
status: lean
lean: TopologyByExample.ShiftOrbit.Escapes.exists_shift
---
## Statement

Let $G$ be a countably infinite group. Enumerating $G$ identifies
$P=\mathbb N^G$ with [Baire space](../spaces/baire-space/index.md). Let
$G$ act on $P$ by $(T_g x)(b)=x(bg)$. Let $\mathcal F$ be a countable
family of infinite subsets of $G$. Let $I$ be a countable set, $J$ an
infinite set, and $L_i\colon J\to G$ for $i\in I$ functions with finite
fibres such that $j\mapsto L_i(j)L_k(j)^{-1}$ has finite fibres
whenever $i\ne k$.

The action is [mixing](shift-orbit-topology.md), and there is a point
$x\in P$ such that

* the map $g\mapsto T_gx$ is injective with dense image,
* $\{T_gx:g\in A\}$ is dense in $P$ for every $A\in\mathcal F$,
* $\{(T_{L_i(j)}x)_{i\in I}:j\in J\}$ is dense in $P^I$.

For every free ultrafilter $r$ on $\mathbb N$, each $A\in\mathcal F$ is
then dense in the [lifted orbit](shift-orbit-topology.md) $X_r$ of $x$,
and $\{(L_i(j))_{i\in I}:j\in J\}$ is dense in $X_r^I$.

## Proof

For mixing, take two nonempty open cylinders $U,V$, say on
finite sets of coordinates $E,F\subseteq G$. The requirements
$z\in U$, $T_g z\in V$ concern disjoint coordinates whenever
$g\notin F^{-1}E$. They can then be met simultaneously.

For any $A\in\mathcal F\cup\{G\}$ and basic open cylinder $V$,
$\bigcup_{g\in A}T_g^{-1}(V)$ is therefore open dense. For
$g\ne 1$, the complement of the fixed set of $T_g$ is also open
dense. To see this, take a coordinate $b$ outside the finitely many
already prescribed and give it a value different from the one at
$bg$. The two coordinates are distinct.

For a basic open box in $P^I$, finitely many values are prescribed
at pairs $(i,b)$. In the shifted tuple these become requirements
on coordinates $bL_i(j)$. Outside a finite set of $j$ the coordinates
are distinct and avoid any fixed finite set of coordinates. Within
one factor this uses cancellation, between factors it uses the
finite fibres of the relative displacements. The union over $j$ of
the inverse images of the box is again open dense.

There are only countably many conditions. Baire space is
[completely metrizable](../properties/completely-metrizable.md),
so the Baire category theorem gives a point meeting them all.
Finally each nonempty open set of a clopen lift contains all orbit
points of some nonempty ordinary open patch. Apply this in the
finitely many constrained factors of any product neighbourhood. $\blacksquare$
