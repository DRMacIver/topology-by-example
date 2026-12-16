---
name: Separation and covering properties of rim trees
kind: transfer
operator: rim-tree
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.normal, result.normal]
  - [~arg1.t1, ~arg1.normal, ~arg1.paracompact, result.paracompact]
  - [~result.lindelof, arg1.lindelof]
  - [~arg1.completely-normal, result.completely-normal]
  - [~result.completely-normal, arg1.completely-normal]
  - [~arg1.perfectly-normal, result.perfectly-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
  - [~arg1.countable-tightness, result.countable-tightness]
  - [~result.countable-tightness, arg1.countable-tightness]
status: lean
lean: TopologyByExample.RimTree.t1
lean_proof: "⟨fun _ ↦ TopologyByExample.RimTree.t1, fun _ ↦ TopologyByExample.RimTree.normal, fun _ _ _ ↦ TopologyByExample.RimTree.para, fun _ ↦ TopologyByExample.RimTree.lind, TopologyByExample.RimTree.cn.mpr, TopologyByExample.RimTree.cn.mp, TopologyByExample.RimTree.pn.mpr, TopologyByExample.RimTree.pn.mp, fun _ ↦ TopologyByExample.RimTree.tight, fun _ ↦ TopologyByExample.RimTree.tightBack⟩"
---
## Statement

The [rim tree](../operators/rim-tree.md) preserves the $T_1$ property
and normality, and preserves paracompactness for normal $T_1$ spaces.
If the tree is Lindelöf, so is $X$. Complete normality, perfect normality
and countable tightness each hold for the tree exactly when they hold for $X$.

## Proof

The tree is the union of the [closed core](rim-tree-dispersion.md) and
the closed initial space in the full tree over $X\sqcup Z$. The added
summand $Z$ is second countable and metrizable. Apply the transfer
results for [paracompactness and normality](biconnected-bridge-tree-paracompact.md),
[complete and perfect normality](biconnected-bridge-tree-normality.md)
and [tightness](biconnected-bridge-tree-tightness.md) to the full tree
and restrict to the closed subspace. In the other direction $X$ itself
is closed in the rim tree. $\blacksquare$
