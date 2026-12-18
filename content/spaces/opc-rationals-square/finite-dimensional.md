---
value: true
status: lean
lean: TopologyByExample.OpcRationalsSquare.finiteDimensional
---
Put $S=\mathbb{Q}^*$. We show that every finite open cover $(U_i)$ of
$S^2$ has an open shrinking of multiplicity at most four.

Split $S^2$ into $\mathbb{Q}^2$, the two copies of $\mathbb{Q}$ with
one coordinate equal to $\infty$, and the singleton $\{(\infty,\infty)\}$.
Each piece $Y$ is a retract of an open subspace $O$ of $S^2$.
Allow the coordinates fixed at $\infty$ to vary freely in $S$ to get
$O$, then reset them to $\infty$ to obtain the retraction $r:O\to Y$.

Each $Y$ is countable and metrizable, hence
[zero-dimensional](../../theorems/countable-completely-regular-implies-zero-dimensional.md)
and [ultraparacompact](../../theorems/zero-dimensional-lindelof-implies-ultraparacompact.md).
Shrink the restricted cover to a disjoint open cover $(W_i)$ of $Y$
by grouping the members of a disjoint refinement by their chosen indices.
The sets $U_i\cap r^{-1}(W_i)$ are open in the square, are pairwise
disjoint, and cover $Y$. For each index take the union of the sets
obtained from the four pieces. This gives a shrinking with at most one
contribution per piece at each point. $\blacksquare$
