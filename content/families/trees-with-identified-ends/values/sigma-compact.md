---
property: sigma-compact
when: [no-other-ends]
value: true
status: lean
lean: TopologyByExample.BranchingSequences.GluedTree.sigmaCompactSpace
lean_proof: "by subst h_no_other_ends; exact TopologyByExample.BranchingSequences.GluedTree.sigmaCompactSpace"
---
The sets $T_n$ are closed subsets of the compact space $T$. So they are compact, and they are also compact subsets of the space by the [properties of spaces with identified pairs of points](../../../glossary/identified-pairs-of-points.md). As $B$ is empty, all other points are given by pairs. There are only countably many of these points. $\blacksquare$
