---
name: 'Paths in locally countable T₁ spaces'
kind: implication
hypotheses: [locally-countable, t1]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.no_paths_locally_countable
cross_ids:
  pi-base: [T000280]
---
## Statement

Every locally countable T₁ space is totally path disconnected.

## Proof

The compact image of any path is covered by finitely many countable
neighbourhoods, so is countable. In this T₁ subspace
[the path must be constant](countable-t1-paths-constant.md).
$\blacksquare$
