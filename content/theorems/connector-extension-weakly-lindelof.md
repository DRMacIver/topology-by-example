---
name: Weak Lindelöfness bounds the number of connectors
kind: transfer
operator: connector-extension
clauses:
  - [~result.weakly-lindelof, arg1.countable]
status: lean
lean: TopologyByExample.ConnectorExtension.not_weaklyLindelof
lean_proof: >-
  fun h ↦ Classical.byContradiction fun hc ↦
  @TopologyByExample.ConnectorExtension.not_weaklyLindelof X _ (not_countable_iff.mp hc) h
---
## Statement

If the [connector extension](../operators/connector-extension.md) of
$X$ is [weakly Lindelöf](../properties/weakly-lindelof.md), then $X$
is [countable](../properties/countable.md).

## Proof

For uncountable $X$ take the open cover by the sets
$X\cup\{g,w,c_x,d_x\}$ for $x\in X$. Each tip $d_x$ is isolated and
belongs to just one member of this cover. A countable subfamily must
miss some tip, so its union cannot be dense. $\blacksquare$
