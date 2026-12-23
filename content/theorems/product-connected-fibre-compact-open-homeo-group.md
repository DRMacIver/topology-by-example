---
name: Compact-open homeomorphism groups of products with connected fibres
kind: transfer
operator: product
clauses:
  - [~arg1.totally-disconnected, ~arg1.compact, ~arg1.t2, ~arg2.connected, ~arg2.locally-compact, ~arg2.locally-connected, ~arg2.t2, result.compact-open-homeo-group]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.ConnectedFibre.compactOpen_of_connected
lean_proof: "fun _ _ _ _ _ _ _ ↦ TopologyByExample.HomeoGroups.ConnectedFibre.compactOpen_of_connected (X := X) (Y := Y)"
---
## Statement

Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space that is [totally disconnected](../properties/totally-disconnected.md). Let $Y$ be a [locally compact](../properties/locally-compact.md), [locally connected](../properties/locally-connected.md) Hausdorff space that is [connected](../properties/connected.md). Then the homeomorphism group of $X\times Y$ [is a topological group in the compact-open topology](../properties/compact-open-homeo-group.md).

The same holds with the two factors exchanged.

## Proof

If $X$ or $Y$ is empty, the homeomorphism group is trivial. Otherwise every homeomorphism of $X\times Y$ [maps each fibre $\{x\}\times Y$ onto a fibre](product-connected-fibre-action.md). The [proof for path-connected fibres](product-path-fibre-compact-open-homeo-group.md) uses only this fact, that $X$ is compact Hausdorff, and that $Y$ is locally compact, locally connected and Hausdorff, so it applies here as well. $\blacksquare$
