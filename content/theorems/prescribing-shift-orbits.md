---
name: 'Prescribing dense sets and tuples in a free shift orbit'
kind: general
concerns:
  properties: [countable, baire, homogeneous, countable-pi-weight]
status: lean
lean: TopologyByExample.ShiftOrbit.Escapes.exists_action
---
## Statement

Let $G$ be a countably infinite group. Give
$P=\mathbb N^G$ the product topology, and act by
$(T_g x)(b)=x(bg)$. Let $\mathcal F$ be any countable family of
infinite subsets of $G$.

One can choose $x\in P$ with a free dense orbit, such that
$\{T_gx:g\in A\}$ is dense for every $A\in\mathcal F$.
There is also a simultaneous version. Let $I$ be countable and
let $L_i\colon J\to G$ for $i\in I$, where $J$ is infinite.
Suppose each $L_i$ has finite fibres and, for $i\ne k$,
$j\mapsto L_i(j)L_k(j)^{-1}$ has finite fibres. We may require
$$
\{(T_{L_i(j)}x)_{i\in I}: j\in J\}
$$
to be dense in $P^I$. These densities persist in every
[clopen lift of the orbit](shift-orbit-topology.md) and the
corresponding power.

## Proof

The action is mixing. Given two nonempty open cylinders, say on
finite sets of coordinates $E,F\subseteq G$, the requirements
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
