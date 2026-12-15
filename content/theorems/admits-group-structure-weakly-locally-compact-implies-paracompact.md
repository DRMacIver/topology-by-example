---
name: Weakly locally compact topological groups are paracompact
kind: implication
hypotheses: [admits-topological-group-structure, weakly-locally-compact]
conclusion: paracompact
status: lean
lean: TopologyByExample.paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
lean_proof: "by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact TopologyByExample.paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup (G := X)"
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md) space that [admits a topological group structure](../properties/admits-topological-group-structure.md) is [paracompact](../properties/paracompact.md).

## Proof

Fix a compatible group structure. A compact neighbourhood $K$ of the identity generates an open $\sigma$-compact subgroup $H$, and the space is the disjoint union of the open left cosets of $H$, each homeomorphic to $H$. A topological group is regular, and a regular space that is a countable union of compact sets is Lindelöf and hence paracompact. A topological sum of paracompact spaces is paracompact. $\blacksquare$
