---
value: true
status: lean
lean: TopologyByExample.LineWithOrigins.paracompact_countable_power
---
## Proof

Let $p$ be the coordinatewise projection onto $\mathbb R^{\mathbb N}$
forgetting which origin was used. To recover each point, take the
[compact parameter space](../../theorems/paracompact-compact-parameter.md)
$\{0,1\}^{\mathbb N}$ of sheet choices. The map sending $(x,b)$ to
the sequence with $n$th entry $x_n$ on sheet $b_n$ is continuous,
since each sheet map is continuous and the two sheet labels are discrete.
The projection $p$ is continuous and the base $\mathbb R^{\mathbb N}$
is metrizable, hence paracompact. The criterion applies. $\blacksquare$
