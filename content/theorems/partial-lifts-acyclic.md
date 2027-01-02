---
name: Acyclicity from partial lifts and trivial first homology
kind: implication
hypotheses: [partial-lifts, aspherical, path-connected, trivial-first-homology, ~empty-space-property]
conclusion: acyclic
status: lean
lean: TopologyByExample.LiftedGroups.acyclic
lean_proof: TopologyByExample.LiftedGroups.acyclic h5 h1
---
## Statement

Suppose $X$ is nonempty, [path connected](../properties/path-connected.md)
and [aspherical](../properties/aspherical.md), with
[trivial first homology](../properties/trivial-first-homology.md).
If its fundamental groups admit [partial lifts through a free group](../properties/partial-lifts.md),
then $X$ is [acyclic](../properties/acyclic.md).

## Proof

All [integral homology above degree one vanishes](partial-lifts-higher-homology.md).
First homology vanishes by hypothesis and reduced zeroth homology
vanishes by path connectedness. $\blacksquare$
