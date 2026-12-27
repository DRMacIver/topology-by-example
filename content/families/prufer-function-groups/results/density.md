---
name: 'The density of the pointwise function group'
order: 2
status: lean
lean: TopologyByExample.PrueferFunction.density_eq
---
## Statement

The density of $G_A$ is $\max(\aleph_0,|A|)$.

## Proof

*Lower bound.* For each $a\in A$, the condition
$f([a,0])\ne f([a,1])$ defines a nonempty open set by
[finite interpolation](../../../theorems/pointwise-function-space-interpolation.md).
Every dense set meets it. A single function meets this condition for
[only countably many centres](crossings.md). Consequently a dense
set $D$ satisfies $|A|\le|D|\cdot\aleph_0$.
The space is infinite and [Hausdorff](../values/t2.md), so any dense
set is infinite.

*Upper bound.* For finite $F\subseteq A$ the subspace $P_F$ of
$P_A$ has [a countable base](../../prufer-surfaces/values/second-countable.md).
Every finite set of points lies in some such subspace. There are at
most $\max(\aleph_0,|A|)$ of them. By
[restriction to these subspaces](../../../theorems/cp-region-networks.md)
the network weight is at most $\max(\aleph_0,|A|)$. Choosing one
point of each nonempty network member gives a dense set. $\blacksquare$
