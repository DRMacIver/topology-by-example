---
name: 'Metrizability of a subspace'
order: 12
status: lean
lean: TopologyByExample.LadderSystems.Data.subspace_equivalences
---
## Statement

Let $Y\subseteq X$. The following properties of $Y$ are equivalent.

* Metrizability.
* Having a point-countable basis, meaning one in which each point
  belongs to at most countably many members.
* [Meta-Lindelöfness](../../../properties/meta-lindelof.md).
* [Collectionwise Hausdorffness](../../../properties/collectionwise-hausdorff.md).

They hold if and only if there is a cutoff $f$ making
$Y\cap U(i,f(i))$ pairwise disjoint for those $i$ with $p_i\in Y$.

## Proof

*Sufficiency of the cutoff.* Take the indicated disjoint sets,
their further tails and the singleton of every retained node.
This is a point-countable basis. In fact a node lies on tails
from at most one tip, and that tip contributes countably many
basic sets.

A point-countable basis [gives meta-Lindelöfness](../../../theorems/point-countable-base-implies-meta-lindelof.md).
The subspace $Y$ is first countable and locally countable, so
[meta-Lindelöfness gives a $\sigma$-locally finite basis](../../../theorems/locally-countable-first-countable-meta-lindelof-implies-sigma-locally-finite-base.md).
It is regular and $T_0$ by the
[clopen basis](../values/zero-dimensional.md) and
[Hausdorffness](../values/t2.md). Thus $Y$ is
[metrizable](../../../theorems/regular-t0-sigma-locally-finite-base-implies-metrizable.md).
Metrizability gives [collectionwise Hausdorffness](../../../theorems/ladder-system-isolated-complement.md)
since off the retained tips all points are isolated.

*Necessity of the cutoff.* The preceding implications reduce the
question to collectionwise Hausdorffness. The retained tips form a
[closed](closed-tips.md) [discrete](discrete-tips.md) subspace of $Y$.
Choose pairwise disjoint open neighbourhoods in $Y$ of these tips,
and shrink each to the trace of a basic neighbourhood. $\blacksquare$
