---
name: First countable topological groups are pseudometrizable
kind: implication
hypotheses: [admits-topological-group-structure, first-countable]
conclusion: pseudometrizable
status: lean
lean: TopologyByExample.pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable
lean_proof: "by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact TopologyByExample.pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable (G := X)"
---
## Statement

Every [first-countable](../properties/first-countable.md) space that [admits a topological group structure](../properties/admits-topological-group-structure.md) is [pseudometrizable](../properties/pseudometrizable.md).

## Proof

Fix a compatible group structure. A countable neighbourhood base at the identity gives a countable base of the right uniformity, since the entourages $\{(x,y) : xy^{-1} \in U\}$ for neighbourhoods $U$ of the identity form a base. A uniform space with a countable base of entourages is pseudometrizable by the Birkhoff–Kakutani construction, and the induced topology is the original one. $\blacksquare$
