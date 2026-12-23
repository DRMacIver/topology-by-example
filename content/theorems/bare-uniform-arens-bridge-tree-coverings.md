---
name: Covering properties and sequences in uniform Arens bridge trees with bare points
kind: transfer
operator: bare-uniform-arens-bridge-tree
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~result.countably-paracompact]
  - [~result.countably-compact]
  - [~arg1.anticompact, result.anticompact]
  - [~result.anticompact, arg1.anticompact]
  - [~arg1.sequentially-discrete, result.sequentially-discrete]
  - [~result.sequentially-discrete, arg1.sequentially-discrete]
  - [~result.sequential]
status: lean
lean: TopologyByExample.ArensTree.bareUniformTree_coverings
lean_proof: "TopologyByExample.ArensTree.bareUniformTree_coverings X"
---
## Statement

The [uniform Arens bridge tree with bare points](../operators/bare-uniform-arens-bridge-tree.md) over a space $X$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md), [anticompact](../properties/anticompact.md) or [sequentially discrete](../properties/sequentially-discrete.md) if and only if $X$ has the same property. It is neither [countably paracompact](../properties/countably-paracompact.md) nor [countably compact](../properties/countably-compact.md) nor [sequential](../properties/sequential.md).

## Proof

Write $T$ for the tree, with the bridge $Z$ and its corners $l$ and $r$, the ultrafilter $\mathcal U$ on $I$, the apexes $a_i$ and the maps $\rho_{w,i}:Z\to T$ of the definition. The proof for the [Arens bridge tree](arens-bridge-tree-coverings.md) uses only that $\mathcal U$ has no finite members, so it applies here. The third condition in the definition of the topology is needed there only for the vertices that are limits of the copies attached to them. $\blacksquare$
