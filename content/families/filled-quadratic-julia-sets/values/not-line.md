---
property: embeddable-in-real-line
value: false
status: lean
lean: TopologyByExample.embeddableInRealLine_filledJuliaSet_iff
when: [bounded, noninterval]
lean_proof: 'fun h ↦ ((TopologyByExample.embeddableInRealLine_filledJuliaSet_iff).mp h).elim (fun hn ↦ hn h_bounded) h_noninterval'
---
For $c\in M$ the [real embedding criterion](../results/real-embedding.md) requires $c=-2$, excluded here. $\blacksquare$
