---
name: Connected locally injectively path connected Hausdorff spaces are injectively path connected
kind: implication
hypotheses: [connected, locally-injectively-path-connected, t2]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_of_preconnected_locally
---
## Statement

Every [connected](../properties/connected.md), [locally injectively path connected](../properties/locally-injectively-path-connected.md)
[Hausdorff](../properties/t2.md) space is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Let $X$ be a connected, locally injectively path connected Hausdorff space. Define a relation on $X$ by declaring $x \sim y$ if $x = y$ or there is an arc in $X$ from $x$ to $y$. The relation is reflexive by definition, symmetric because reversing the parameter $t \mapsto 1 - t$ reverses an arc, and transitive because $X$ is Hausdorff and [two arcs in a Hausdorff space can be joined](joining-arcs-in-hausdorff-spaces.md). Thus $\sim$ is an equivalence relation.

For each $x \in X$, local injective path connectedness gives an injectively path connected neighbourhood $N$ of $x$, which contains an open neighbourhood $U$ of $x$. Every point of $U$ is equivalent to $x$, so every equivalence class is open in $X$. The complement of any equivalence class is a union of the remaining classes and is therefore also open. For any $x, y \in X$, the equivalence class of $x$ is a nonempty clopen subset of the connected space $X$, so it equals $X$ and contains $y$. Hence $X$ is injectively path connected. $\blacksquare$
