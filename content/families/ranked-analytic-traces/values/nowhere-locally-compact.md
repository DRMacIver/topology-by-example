---
property: nowhere-locally-compact
value: true
when: [continuous, noncompact]
status: lean
lean: TopologyByExample.RankedTrace.nowhere_locally_compact
lean_proof: 'TopologyByExample.RankedTrace.nowhere_locally_compact h_continuous h_noncompact'
---
The extension is Hausdorff since its topology contains the ordinary
topology. Each compact subspace is regular, hence
[nowhere dense in the ordinary line](../results/regular-subspaces.md).
Every nonempty refined open set contains an
[ordinary open piece](../results/density.md), so has no compact superset. $\blacksquare$
