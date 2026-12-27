---
property: admits-topological-group-structure
value: true
status: lean
lean: TopologyByExample.homeomorph_cantor_frontier_markedMandelbrotSet_iff
when: [cantor]
lean_proof: 'by obtain ⟨e⟩ := TopologyByExample.homeomorph_cantor_frontier_markedMandelbrotSet_iff.mpr h_cantor; exact (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff e).mpr TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure'
---
Transport coordinatewise addition modulo two across the
[Cantor homeomorphism](../results/cantor.md). $\blacksquare$
