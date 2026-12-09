---
name: T1 spaces with finite homeomorphism group and open orbits are discrete
kind: implication
hypotheses:
- finite-homeomorphism-group
- t1
- open-orbits
conclusion: discrete
status: lean
lean: TopologyByExample.HomeoGroups.finiteHomeo_t1_openOrbits_discrete
---
## Statement

Every [$T_1$](../properties/t1.md) space with a [finite homeomorphism group](../properties/finite-homeomorphism-group.md) and [open orbits](../properties/open-orbits.md) is [discrete](../properties/discrete.md).

## Proof

For each $x \in X$, its orbit $O_x$ is finite (since $\operatorname{Homeo}(X)$ is finite) and open. Because $X$ is $T_1$, the finite set $O_x \setminus \{x\}$ is closed, so $\{x\} = O_x \setminus (O_x \setminus \{x\})$ is open. $\blacksquare$
