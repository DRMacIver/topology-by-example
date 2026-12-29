---
name: Disjoint chart boxes for the fixed points in a prescribed patch
kind: general
concerns: {properties: [compact, locally-n-euclidean, baire]}
status: lean
lean: TopologyByExample.FixedPointIndex.tame_on_patch
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space.
Suppose for a fixed $m\ge1$ every point of $X$ is the image of zero
under an open embedding $\mathbb R^m\to X$, called a chart.
An open chart box is the image of the open unit cube $(-1,1)^m$
under such an embedding.

Let $K\subseteq X$ be compact, $O$ an open neighbourhood of $K$
and $f\colon X\to X$ continuous. For every $\varepsilon>0$
there is an isotopy $P_t$ from the identity fixing the complement
of $O$ throughout, moving every point by less than $\varepsilon$
at all times, such that
$$
K\cap\{x:P_1(f(x))=x\}
$$
admits finite covers by pairwise disjoint open chart boxes of
arbitrarily small diameter. Each $P_t$ is a homeomorphism and
both $P_t(x)$ and $P_t^{-1}(x)$ are continuous in $(t,x)$.

## Proof

Cover $K$ by finitely many open chart boxes $U_i$ with closures
in $O$. Remove the preceding closed boxes from each $U_i$ to
obtain disjoint open sets $W_i$. Their union $W$ contains every
point of $K$ outside the union $A$ of the original box boundaries.

Exhaust $W$ by the compact sets $C_n$ obtained by removing the open
$1/n$-neighbourhood of $X\setminus W$, for $n\ge 1$. Each
$C_n\cap W_i$ is compact, since the other $W_j$ cover its complement
in $C_n$. In the chart for $U_i$ choose a finite part of a cubical
grid covering $C_n\cap W_i$ by closed cubes in $W_i$, of diameter
less than $1/n$ in $X$. This is possible by compactness and uniform
continuity on the original closed box. Put $B_n$ equal to $A$
together with the boundaries of all the selected cubes at this stage.

Any compact subset of $K$ missing every $B_n$ is contained in $W$,
so eventually it lies in $C_n$. It misses the grid boundaries and
hence is covered by the pairwise disjoint interiors of the cubes.
Each interior is an open chart box by translation and rescaling.

Use the [complete metric of isotopies](manifold-generic-coincidences.md)
and restrict to the closed subspace fixing the complement of $O$.
For each $n$ the condition that $P_1 f$ have no fixed point on
$B_n$ is open by compactness. It is dense as well. Given an initial
isotopy $Q_t$ in the subspace, the
[boundary argument](manifold-small-isotopy-boxes.md) gives an
arbitrarily small isotopy $J_t$ fixing the complement of $O$ such
that $J_1$ differs from $Q_1 f$ at every point of $B_n$. Hence
$P_t=J_t^{-1}Q_t$ satisfies the condition and is arbitrarily
close to $Q_t$ in both directions by uniform continuity. Baire's
theorem gives an isotopy as close to the stationary one as desired
satisfying all the conditions, as required. $\blacksquare$
