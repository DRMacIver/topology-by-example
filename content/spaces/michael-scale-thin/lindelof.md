---
value: independent
cases:
  - axioms: [bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.MichaelScale.Scale.small_lindelof
    lean_proof: 'TopologyByExample.MichaelScale.Scale.small_lindelof TopologyByExample.MichaelScale.thinScale (Unit)'
  - axioms: [~bounding-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.MichaelScale.Scale.large_not_lindelof
    lean_proof: 'TopologyByExample.MichaelScale.Scale.large_not_lindelof TopologyByExample.MichaelScale.thinScale (Unit)'
---
The [Lindelöf criterion](../../families/michael-scale-powers/results/lindelof.md)
reduces to $\mathfrak b=\aleph_1$ for a finite power. $\blacksquare$
