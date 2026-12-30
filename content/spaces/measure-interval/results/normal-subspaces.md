---
name: 'Normal Borel subspaces are exactly the null sets'
order: 4
status: lean
lean: TopologyByExample.MeasureInterval.example_normal_borel
---
## Statement

For a Borel set $A$ of $X$, the subspace $A$ is normal if and
only if $\lambda(A)=0$. This is equivalent to discreteness.

## Proof

*From nullity to normality.* A null set is
[closed and discrete](meagre-sets.md), hence normal.

*From normality to nullity.* A [Borel subspace](borel-sets.md)
is strongly Choquet. By the
[normal subspace criterion](../../../theorems/measure-traces-normal-strong.md),
a normal strongly Choquet subspace is null. Since every discrete
space is normal, this also proves the equivalence with discreteness. $\blacksquare$
