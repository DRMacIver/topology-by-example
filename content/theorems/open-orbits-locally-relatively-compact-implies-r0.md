---
name: Locally relatively compact spaces with open homeomorphism orbits are R₀
kind: implication
hypotheses: [open-orbits, locally-relatively-compact]
conclusion: r0
status: lean
lean: TopologyByExample.StrongLocalCones.r0_of_locallyRelativelyCompact
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
space with [open homeomorphism orbits](../properties/open-orbits.md)
is [$R_0$](../properties/r0.md).

## Proof

Each point $x$ belongs to an open set $U$ with compact closure.
Then $\overline{\{x\}}$ is a closed subset of $\overline U$ and is
therefore compact. Apply the
[criterion using compact point closures](open-orbits-compact-point-closures.md).
$\blacksquare$
