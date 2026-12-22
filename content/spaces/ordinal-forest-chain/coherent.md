---
value: true
status: lean
lean: TopologyByExample.ForestChain.coherence
---
## Proof

Let $A$ be compact saturated in $K$. Its trace on $Y$ is closed.
Indeed if $y\in Y\setminus A$, choose an open set containing $A$
and missing $y$. Each vertex of $A$ has a test missing $y$ by the
[finite intersection argument](contains-beta-nat.md). Each point of
$A\cap Y$ also has a clopen neighbourhood in $Y$ missing $y$.
The corresponding open lifts cover $A$. Finitely many suffice, so
the union of the associated clopens contains $A\cap Y$ and misses $y$.

Let $B$ also be compact saturated. From an open cover of $A\cap B$
choose finitely many members covering the common trace on the compact
space $Y$. Write $V$ for their union. For each copy $H_i$ meeting
$(A\cap B)\setminus V$, select one point there.

Every subset of the selected points is closed in $K$. Its trace on
each [Hausdorff forest](countable-dimensional.md) is empty or a singleton.
For each $y$ only finitely many selected points can be copies of $r_y$.
Indeed every neighbourhood of such a root contains $y$, by the same
finite intersection argument. So if any copy of $r_y$ is selected,
saturation puts $y$ in $A\cap B$, hence in $V$, and $V$ then contains
all sufficiently late copies of the root. Thus the complement of any
subset of the selection satisfies all the openness conditions.

The selected set is therefore closed and discrete in $A$, hence finite.
In each of the finitely many remaining forests the traces of $A$ and
$B$ are compact since the forest is closed. Their intersection is
compact by Hausdorffness, giving a finite subcover of the remaining
points.

In $X$ the trace on the closed subspace $K$ of a compact saturated set
is again compact saturated. The part of an intersection in $T$ is
compact because $T$ is [Noetherian](../nat-top-scott/noetherian.md).
Combining these two parts proves coherence. $\blacksquare$
