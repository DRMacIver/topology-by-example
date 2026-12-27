---
name: Compactness passes to the global cocountable coarsening
kind: transfer
operator: global-cocountable-coarsening
rule: all-implies
property: compact
status: lean
lean: TopologyByExample.CocountableOpens.compact
---
## Statement

If $X$ is [compact](../properties/compact.md), so is its
[global cocountable coarsening](../operators/global-cocountable-coarsening.md).

## Proof

Every cover by open sets of the coarsening is already an open
cover of the original space, so has a finite subcover. $\blacksquare$
