---
value: independent
cases:
  - axioms: [bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.MichaelScale.Scale.omega_rothberger
    lean_proof: 'TopologyByExample.MichaelScale.Scale.omega_rothberger TopologyByExample.MichaelScale.thinScale (Unit)'
  - axioms: [~bounding-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.MichaelScale.Scale.large_not_rothberger
    lean_proof: 'TopologyByExample.MichaelScale.Scale.large_not_rothberger TopologyByExample.MichaelScale.thinScale (Unit)'
---
The [finite-power theorem](../../families/michael-scale-powers/results/finite.md)
gives the Rothberger property in every finite power when
$\mathfrak b=\aleph_1$. Equivalently, the space is ω-Rothberger.
The converse follows from [Lindelöfness](lindelof.md). $\blacksquare$
