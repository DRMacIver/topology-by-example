---
name: Spaces with a closed discrete subset of cardinality $\mathfrak{c}$ have a closed point
kind: implication
hypotheses: [closed-discrete-continuum]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.SizeTwoGapResolutions.hasClosedPoint_of_closedDiscreteContinuum
---
## Statement

Every space that [contains a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md) [has a closed point](../properties/has-closed-point.md).

## Proof

If $S \subseteq X$ is closed, discrete, and of cardinality at least $\mathfrak{c}$, then $S$ is nonempty; every singleton $\{x\} \subseteq S$ is closed in $S$ and therefore closed in $X$. $\blacksquare$
