---
value: true
status: lean
lean: TopologyByExample.GroupableLuzinSpace.baireSpace
lean_proof: TopologyByExample.GroupableLuzinSpace.baireSpace required_pos_ch
---
Every Borel superset of $Y$ in $G$ is comeager.
Indeed, use the constant sequence with that value in the
[enlargement theorem](../../theorems/luzin-extension-borel-covers.md).

If a nonempty open $U\subseteq G$ met $Y$ in a countable set, then
$(G\setminus U)\cup(Y\cap U)$ would be a comeager Borel superset of $Y$.
This would make $U$ meagre, since $U\setminus Y$ would be meagre and
$G$ has no isolated points. But $G$ is completely metrizable and hence Baire.

Thus every nonempty open subset of $Y$ is uncountable.
A meagre subset of $Y$ is meagre in $G$, since a nowhere dense
subset of a subspace is nowhere dense in the ambient space.
It is therefore countable by the [Luzin property](results/luzin.md).
So no nonempty open subset of $Y$ is meagre. $\blacksquare$
