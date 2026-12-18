---
name: Nonempty T₀ submetacompact spaces have a closed point
kind: implication
hypotheses: [t0, submetacompact, ~empty-space-property]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.hasClosedPoint_of_t0_submetacompact
---
## Statement

Every nonempty [T₀](../properties/t0.md) [submetacompact](../properties/submetacompact.md)
space has a [closed point](../properties/has-closed-point.md). In fact, every point
specialises to a closed point.

## Proof

Fix $x$ and let $K=\overline{\{x\}}$. Every open set meeting $K$ contains $x$.
To see that $K$ is compact, take an open cover of $K$ by ambient open sets and
add $X\setminus K$. By submetacompactness this cover has an open refinement
in which only finitely many members contain $x$. Those members cover all of
$K$, and each lies in a member of the original cover.

The nonempty compact T₀ subspace $K$ has a closed point. It is closed in $X$
since $K$ is closed. $\blacksquare$
