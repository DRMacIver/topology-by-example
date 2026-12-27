---
name: 'Normality and the size of the set of centres'
order: 8
status: lean
lean: TopologyByExample.Pruefer.normalSpace_iff
---
## Statement

The surface $P_A$ is normal if and only if $A$ is countable.

## Proof

*If $A$ is countable.* The surface is
[metrizable](../values/metrizable.md), hence normal.

*If the surface is normal.* The sections $\{[a,0]:a\in A\}$ and
$\{[a,1]:a\in A\}$ are disjoint [closed sets](closed-portions.md).
Separate them by disjoint open neighbourhoods. The
[crossing argument](crossings.md) with $s=1$ shows that $A$ is
countable. $\blacksquare$
