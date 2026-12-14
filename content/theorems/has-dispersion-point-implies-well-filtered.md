---
name: Every space with a dispersion point is well-filtered
kind: implication
hypotheses: [has-dispersion-point]
conclusion: well-filtered
status: lean
lean: TopologyByExample.hasDispersionPoint_wellFilteredSpace
---
## Statement

Every topological space that [has a dispersion point](../properties/has-dispersion-point.md) is [well-filtered](../properties/well-filtered.md).

## Proof

If $X$ is $T_0$, then $X$ is sober and hence well-filtered. If $X$ is not $T_0$, then $X$ is indiscrete, hence regular, and therefore well-filtered. $\blacksquare$
