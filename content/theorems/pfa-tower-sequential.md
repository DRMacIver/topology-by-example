---
name: Countably tight locally compact Hausdorff spaces are sequential under PFA and the tower hypothesis
kind: implication
hypotheses: [t2, locally-compact, countable-tightness]
conclusion: sequential
axioms: [pfa, tower-number-continuum]
status: lean
lean: TopologyByExample.CompactHausdorff.sequential_of_pfa_tower_t2_weaklyLocallyCompact
lean_proof: "TopologyByExample.CompactHausdorff.sequential_of_pfa_tower_t2_weaklyLocallyCompact (TopologyByExample.SetTheory.PFAFor.base a1) a2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md). Every [countably tight](../properties/countable-tightness.md) [locally compact](../properties/locally-compact.md) [Hausdorff](../properties/t2.md) space is [sequential](../properties/sequential.md).

## Proof

Under these hypotheses every countably tight compact Hausdorff space is sequential by the sequentiality theorem of Balogh. A sequentially closed set thus has closed trace on each compact neighbourhood, since countable tightness passes to subspaces. Such neighbourhoods exist at each point, so the set is closed. $\blacksquare$
