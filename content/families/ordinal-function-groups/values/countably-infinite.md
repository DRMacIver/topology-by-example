---
property: countably-infinite
value: true
when: [countable-domain, discrete]
status: lean
lean: TopologyByExample.OrdinalFunction.discrete_size
lean_proof: '(TopologyByExample.OrdinalFunction.discrete_size α G).trans (h_countable_domain.symm ▸ Cardinal.aleph_zero)'
---
For $\alpha=0$ and $G$ discrete the
[cardinality formula](../results/discrete-size.md) gives exactly
$\aleph_0$. $\blacksquare$
