---
property: weight-at-most-c
value: false
when: [larger]
status: lean
lean: TopologyByExample.OrdinalFunction.weight_continuum
lean_proof: 'fun hw ↦ h_larger.not_ge ((TopologyByExample.OrdinalFunction.weight_continuum α G).mp hw)'
---
The [weight](../results/invariants.md) is
$\aleph_\alpha>\mathfrak c$. $\blacksquare$
