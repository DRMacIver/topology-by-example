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
[second countable](second-countable.md), so the decreasing base
argument there gives $\alpha_3$.

*Dense subspaces fail $\alpha_3$.* The traces of distinct branches
with a common label [witness this failure](../values/not-alpha-3.md).
$\blacksquare$
