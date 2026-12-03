---
name: Connected locally arc connected Hausdorff spaces are arc connected
kind: implication
hypotheses: [connected, locally-arc-connected, t2]
conclusion: arc-connected
status: lean
lean: TopologyByExample.arcConnectedSpace_of_preconnected_locallyArcConnected
---
## Statement

Every [connected](../properties/connected.md), [locally arc connected](../properties/locally-arc-connected.md)
[Hausdorff](../properties/t2.md) space is [arc connected](../properties/arc-connected.md).

## Proof

Let $X$ be a connected, locally arc connected Hausdorff space. Define a relation on $X$ by declaring $x \sim y$ if $x = y$ or there is an arc in $X$ from $x$ to $y$. The relation is reflexive by definition, symmetric because reversing the parameter $t \mapsto 1 - t$ reverses an arc, and transitive because $X$ is Hausdorff and [two arcs in a Hausdorff space can be joined](joining-arcs-in-hausdorff-spaces.md). Thus $\sim$ is an equivalence relation.

For each $x \in X$, local arc connectedness gives an arc-connected neighbourhood $N$ of $x$, which contains an open neighbourhood $U$ of $x$. Every point of $U$ is equivalent to $x$, so every equivalence class is open in $X$. The complement of any equivalence class is a union of the remaining classes and is therefore also open. For any $x, y \in X$, the equivalence class of $x$ is a nonempty clopen subset of the connected space $X$, so it equals $X$ and contains $y$. Hence $X$ is arc connected. $\blacksquare$
