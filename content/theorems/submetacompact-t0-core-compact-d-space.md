---
name: Discrete kernels from submetacompactness and core-compactness
kind: implication
hypotheses: [submetacompact, t0, core-compact]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_submetacompact_coreCompact
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[$T_0$](../properties/t0.md) space that is [core-compact](../properties/core-compact.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Cover $X$ by opens way below $X$. Every closed subset $F$ of $X$
contained in a member of this cover is compact. Indeed, extend any
cover of $F$ by ambient open sets to a cover of $X$ by adjoining
$X\setminus F$. Finitely many members suffice for the open set
containing $F$, so the original cover has a finite subcover of $F$.

Each of these closed subsets is therefore a
[compact $T_0$ space and hence a D-space](compact-t0-implies-van-douwen-d-space.md).
Apply the [submetacompact refinement criterion](submetacompact-closed-subspaces-kernel.md). $\blacksquare$
