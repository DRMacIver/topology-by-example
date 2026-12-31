---
name: Finite covers after open enlargement under PFA
kind: general
concerns: {properties: [countable-tightness, compact, countably-compact]}
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.finite_enlargement
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Let $H\subseteq K\subseteq X$,
where $H$ is [countably compact](../properties/countably-compact.md),
$K$ is [compact](../properties/compact.md) and $X$ has
[countable tightness](../properties/countable-tightness.md).
For each $y\in H$ let $U_y,V_y$ be open in $X$ with
$$
y\in U_y,\qquad K\cap\overline{H\cap U_y}\subseteq V_y.
$$
Then finitely many of the $V_y$ cover $H$.

## Proof

Suppose no finite subfamily covers $H$. Choose a cluster point in $H$
for each sequence in $H$, and for every finite $E\subseteq H$ choose a
point of $H$ outside $\bigcup_{y\in E}V_y$. Starting with one point,
close a set $B\subseteq H$ under these choices. This takes at most
$\omega_1$ stages, since each operation has only countably many inputs.
The size stays at most $\mathfrak c$ since $\mathfrak c^{\aleph_0}=\mathfrak c$.
In particular $B$ is countably compact.

The sets $B\setminus V_y$ for $y\in B$ have the finite intersection
property. Extend them to a maximal family $\mathcal A$ of subsets of
$B$ whose closures in $B$ have the finite intersection property.
We use the [large set theorem](pfa-sequence-from-large-sets.md) with the
inclusion $B\to X$, taking $A^*=B\cap\overline A$ for $A\in\mathcal A$.
Any subset of $B$ meeting every countable intersection of these stars
belongs to $\mathcal A$ by maximality.

For each finite $\mathcal C\subseteq\mathcal A$, take a point of
$\bigcap_{A\in\mathcal C} A^*$. For each $A\in\mathcal C$, choose a
countable subset of $A$ whose closure contains this point, and let
$s(\mathcal C)$ be the union of these subsets. For countable
$\mathcal B\subseteq\mathcal A$, write $S$ for the union of the samples
$s(\mathcal C)$ with $\mathcal C\subseteq\mathcal B$ finite.
The sets $B\cap\overline{A\cap S}$ for $A\in\mathcal B$ are closed in
$B$ and have the finite intersection property, so countable compactness
gives a common point. This verifies the sample condition.

Use $U_y$ and the large set $B\setminus V_y$ in the theorem. It gives
an $\omega_1$-sequence in $B$ such that at each cut the initial segment
lies in some $U_y$ and the tail misses $V_y$. In $K$ the closure of the
initial segment lies in $V_y$ and the closure of the tail misses it.
This is impossible. By compactness some point of $K$ lies in every
tail closure. By countable tightness it is in the closure of a countable
set of terms, hence in the closure of an initial segment. $\blacksquare$
