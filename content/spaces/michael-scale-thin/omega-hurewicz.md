---
value: independent
cases:
  - axioms: [bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.MichaelScale.Scale.omega_hurewicz
    lean_proof: 'TopologyByExample.MichaelScale.Scale.omega_hurewicz TopologyByExample.MichaelScale.thinScale (Unit)'
  - axioms: [~bounding-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.MichaelScale.Scale.large_not_hurewicz
    lean_proof: 'TopologyByExample.MichaelScale.Scale.large_not_hurewicz TopologyByExample.MichaelScale.thinScale (Unit)'
---
Under $\mathfrak b=\aleph_1$ use the [finite-power theorem](../../families/michael-scale-powers/results/finite.md).
Otherwise even [Lindelöfness](lindelof.md) fails. $\blacksquare$
