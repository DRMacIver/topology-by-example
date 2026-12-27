---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.IncidentTwins.Graph.card_ch
    lean_proof: 'TopologyByExample.IncidentTwins.Graph.card_ch TopologyByExample.IncidentTwins.smallSample'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.IncidentTwins.Graph.card_not_ch
    lean_proof: 'TopologyByExample.IncidentTwins.Graph.card_not_ch TopologyByExample.IncidentTwins.smallSample'
---
The [cardinality](../../families/incident-twins/values/cardinality-c.md) is $\mathfrak c$.
This equals $\aleph_1$ exactly under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
