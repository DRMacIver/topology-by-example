---
name: The subspaces with property $\alpha_3$
order: 10
status: lean
lean: TopologyByExample.VanDouwen.alpha_three_iff_not_dense
---
## Statement

The subspace $S$ has property $\alpha_3$ if and only if $S$ is not
dense in $X$.

## Proof

*Non-dense subspaces have $\alpha_3$.* They are
[second countable](second-countable.md) and hence
[first countable](../../../theorems/second-countable-implies-first-countable.md).
First countable spaces [have $\alpha_1$](../../../theorems/first-countable-implies-alpha-1.md),
which implies [$\alpha_{1.5}$](../../../theorems/alpha-1-implies-alpha-1-5.md),
[$\alpha_2$](../../../theorems/alpha-1-5-implies-alpha-2.md) and
[$\alpha_3$](../../../theorems/alpha-2-implies-alpha-3.md).

*Dense subspaces fail $\alpha_3$.* The traces of distinct branches
with a common label [witness this failure](../values/not-alpha-3.md).
$\blacksquare$
