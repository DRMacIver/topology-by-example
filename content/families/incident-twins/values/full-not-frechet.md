---
property: frechet-urysohn
when: [selective, full, many]
value: false
status: lean
lean: TopologyByExample.IncidentTwins.Graph.full_not_frechet
lean_proof: 'TopologyByExample.IncidentTwins.Graph.full_not_frechet G h_selective h_full h_many'
---
The [sequence criterion](../results/active.md) would give first
countability and hence
[continuous Urysohn separation](../results/first-strong.md).
This contradicts the [complete graph test](../results/full.md)
for uncountable $A$. $\blacksquare$
