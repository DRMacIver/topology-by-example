---
name: 'Separable images lie in countable sectors'
status: lean
lean: TopologyByExample.HomogeneousSigma.separable_support
order: 6
---
## Statement

Every continuous map from a separable space to $S(X,I)$ takes its
values in a countable sector.

## Proof

Choose a countable dense set in the domain. The supports of its
images have countable union $C$. The inverse image of the
[closed sector](sectors.md) on $C$ is closed and contains the dense
set, hence is the whole space. $\blacksquare$
