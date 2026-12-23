---
condition: nontrivial
when: [uncountable]
value: true
status: lean
lean: TopologyByExample.SigmaPowers.not_compact
lean_proof: "not_subsingleton_iff_nontrivial.1 fun h ↦ TopologyByExample.SigmaPowers.not_compact (I := I) (M := M) (@Finite.compactSpace _ _ (@Finite.of_subsingleton _ h))"
---
The space is [not compact](compact.md), so it has more than one point. $\blacksquare$
