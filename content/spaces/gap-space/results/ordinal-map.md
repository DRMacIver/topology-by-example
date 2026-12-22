---
name: Continuity of the ordinal parametrisation
order: 1
status: lean
lean: TopologyByExample.GapSpace.continuous_edge
---
## Statement

The map $\alpha\mapsto e_\alpha$ from the
[first uncountable ordinal](../../omega-one/index.md) into the
[space built from the gap](../index.md) is continuous.

## Proof

The inverse image of $N(\beta,\alpha,F)$ is $(\beta,\alpha]$,
which is open as the interval $(\beta,\alpha+1)$. An isolated
singleton of $D$ has empty inverse image, and the inverse image
of $\{e_0\}$ is the open set $[0,1)$. $\blacksquare$
