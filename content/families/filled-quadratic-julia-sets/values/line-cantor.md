---
property: embeddable-in-real-line
value: true
status: lean
lean: TopologyByExample.embeddableInRealLine_filledJuliaSet_iff
when: [escaping]
lean_proof: '(TopologyByExample.embeddableInRealLine_filledJuliaSet_iff).mpr (Or.inl h_escaping)'
---
For $c\notin M$ use the [real embedding criterion](../results/real-embedding.md), which gives a Cantor subset of the line. $\blacksquare$
