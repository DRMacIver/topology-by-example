---
name: Convergence properties of decorated countable-apex fan bouquets
kind: transfer
operator: decorated-countable-apex-fan-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.countable-tightness, result.countable-tightness]
  - [~arg1.sequential, result.sequential]
  - [~result.sequential, arg1.sequential]
status: lean
lean: TopologyByExample.LiphamBouquet.tight
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.tight (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row) X, (TopologyByExample.LiphamBouquet.sequential (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row) X).mp, (TopologyByExample.LiphamBouquet.sequential (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row) X).mpr⟩"
---
## Statement

For nonempty $X$ the [decorated countable-apex fan bouquet](../operators/decorated-countable-apex-fan-bouquet.md) preserves countable tightness and
is sequential exactly when $X$ is sequential.

## Proof

Sequential closedness pulls back under each attaching map. On the
[countable-apex fan tree](../spaces/countable-apex-fan-tree/sequential.md) and on any
additional metrizable fan it gives closedness. If $X$ is sequential
as well, the final topology gives closedness in the whole space.
Conversely $X$ is a closed subspace.

For a set $A$ let $S$ be the union of the closures of its countable
subsets. Every countable subset of $S$ lies in the closure of a single
countable subset of $A$, by taking a countable union. Thus the preimage
of $S$ under any continuous map from a countably tight space is closed.
Apply this to the label space and each tree, using countable tightness
of sequential spaces. Then $S$ is closed and equals the closure of $A$. $\blacksquare$
