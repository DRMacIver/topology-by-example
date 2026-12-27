---
value: independent
cases:
  - axioms: [bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.MichaelScale.Scale.size_one
    lean_proof: 'TopologyByExample.MichaelScale.Scale.size_one TopologyByExample.MichaelScale.full (Fin 2)'
  - axioms: [~bounding-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.MichaelScale.Scale.above_one
    lean_proof: 'TopologyByExample.MichaelScale.Scale.above_one TopologyByExample.MichaelScale.full (Fin 2)'
---
The [finite-power cardinality](../../families/michael-scale-powers/results/finite-size.md)
is $\mathfrak b$. $\blacksquare$
