---
property: embeddable-in-real-line
value: true
status: lean
lean: TopologyByExample.homeomorph_cantor_frontier_markedMandelbrotSet_iff
when: [cantor]
lean_proof: 'by obtain ⟨e⟩ := TopologyByExample.homeomorph_cantor_frontier_markedMandelbrotSet_iff.mpr h_cantor; exact (TopologyByExample.Homeomorph.embeddableInRealLine_iff e).mpr TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine'
---
The [Cantor homeomorphism](../results/cantor.md) identifies this space with
the binary sequence space. Using those bits as the ternary digits zero
and two embeds it in the real line. $\blacksquare$
