---
name: 'Continuous recovery of the quadratic parameter'
status: lean
lean: TopologyByExample.exists_continuous_quadratic_parameter
order: 57
---
## Statement

Take the family of all compact plane sets $A$ satisfying
$J_c\subseteq A\subseteq K_c$ for some $c$. In the Hausdorff metric
on this family, $c$ is a continuous function of $A$.

## Proof

The [lower semicontinuity of Julia sets](lower-semicontinuity.md)
gives open sets of parameters for the condition $J_c\cap U\ne\varnothing$
for open $U$. The [filled graph](../../../spaces/filled-quadratic-julia-graph/index.md)
is closed and its [projection to the starting point](../../../spaces/filled-quadratic-julia-graph/results/starting-point.md)
is proper. Thus the parameters for which $K_c$ meets a given compact
set form a compact set. The [closed family criterion](../../../theorems/compact-fibre-inclusions.md)
applies even if $c$ is restricted to a closed set.

Now $J_c\subseteq K_b$ [forces $c=b$](containment.md). Apply the
[recovery theorem](../../../theorems/compact-fibre-recovery.md)
with the identity on parameters. The Vietoris topology here is the
Hausdorff metric topology. $\blacksquare$
