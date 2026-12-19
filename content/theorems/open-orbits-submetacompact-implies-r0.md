---
name: Submetacompact spaces with open homeomorphism orbits are R₀
kind: implication
hypotheses: [open-orbits, submetacompact]
conclusion: r0
status: lean
lean: TopologyByExample.OrbitCompactClosures.r0_of_submetacompact
---
## Statement

Every [submetacompact](../properties/submetacompact.md) space with
[open homeomorphism orbits](../properties/open-orbits.md)
is [R₀](../properties/r0.md).

## Proof

By the [compact point closure criterion](open-orbits-compact-point-closures.md)
it suffices to show that $K=\overline{\{x\}}$ is compact for each $x$.
Take a cover of $K$ by ambient open sets and add $X\setminus K$.
By submetacompactness there is an open cover refining this cover
in which only finitely many members contain $x$.
Every open set meeting $K$ contains $x$. Thus those finitely many
members cover $K$, and each lies in a member of the original cover.
$\blacksquare$
