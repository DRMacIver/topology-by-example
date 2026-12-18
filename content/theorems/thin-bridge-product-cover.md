---
name: Separation and covering properties of thin bridge products
kind: transfer
operator: thin-bridge-product
conditions: [arg1.nonempty]
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.compact, result.lindelof]
  - [~arg1.compact, ~arg1.t2, result.normal]
  - [~result.completely-normal, arg1.completely-normal]
status: lean
lean: TopologyByExample.ThinProduct.normal
lean_proof: "⟨fun _ ↦ TopologyByExample.PortProduct.t1 (TopologyByExample.ThinProduct.ports TopologyByExample.ThinBridgeTree.carrier) X (TopologyByExample.ThinProduct.closed TopologyByExample.ThinBridgeTree.carrier), fun _ ↦ TopologyByExample.ThinProduct.lind TopologyByExample.ThinBridgeTree.carrier X, fun _ _ ↦ TopologyByExample.ThinProduct.normal TopologyByExample.ThinBridgeTree.carrier X, (TopologyByExample.ThinProduct.reflect TopologyByExample.ThinBridgeTree.carrier X TopologyByExample.ThinBridgeTree.size).1⟩"
---
## Statement

For nonempty $X$ the [thin bridge product](../operators/thin-bridge-product.md) preserves $T_1$ and reflects complete
normality. It is Lindelöf for compact $X$ and normal for compact Hausdorff $X$.

## Proof

The quotient map is closed. Saturating a closed set adds only full
fibres over a subset of the closed discrete set of apexes. Thus closed
points remain closed and each ordinary fibre is a closed copy of $X$.
For compact $X$ the original product is Lindelöf since
[the tree is Lindelöf](../spaces/thin-bridge-tree/lindelof.md). If $X$ is also
Hausdorff this product is regular, hence normal. To separate two disjoint
closed sets in the quotient, separate their preimages by open sets and
take the points whose entire fibres lie in the respective open sets. $\blacksquare$
