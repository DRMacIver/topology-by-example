---
property: sigma-compact
when: [ends, not-sigma-compact]
value: false
status: lean
lean: TopologyByExample.EndTree.Space.not_sigmaCompactSpace
lean_proof: "TopologyByExample.EndTree.Space.not_sigmaCompactSpace h_ends h_not_sigma_compact"
---
The space $Y$ is homeomorphic to a closed subspace of the space, by the [description of the refined topology](../../../glossary/refinement-along-closed-subset.md). Closed subspaces of $\sigma$-compact spaces are $\sigma$-compact, but $Y$ is not $\sigma$-compact. $\blacksquare$
