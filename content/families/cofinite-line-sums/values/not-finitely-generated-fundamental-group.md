---
property: finitely-generated-fundamental-group
value: false
status: lean
references:
  - source: hatcher-algebraic-topology-ch2
    locator: '§2.A, Theorem 2A.1, p. 166'
    note: 'first homology as the abelianization of the fundamental group'
lean: TopologyByExample.CofiniteLineSums.not_fg_pi1
lean_proof: "TopologyByExample.CofiniteLineSums.not_fg_pi1 (D := D)"
---
The space is [path connected](injectively-path-connected.md). The degree-one Hurewicz theorem identifies its first integral homology group with the abelianization of the fundamental group. A finite generating set for the latter would give one for its abelianization, contradicting the [first homology computation](../results/first-homology.md). $\blacksquare$
