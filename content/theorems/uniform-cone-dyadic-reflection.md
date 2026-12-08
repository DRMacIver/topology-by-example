---
name: Dyadicity of a uniform-height cone passes to its underlying space
kind: transfer
operator: uniform-cone
clauses:
  - [~result.dyadic, arg1.dyadic]
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_of_uniformCone_dyadic
lean_proof: fun _ ↦ TopologyByExample.CompactHausdorff.dyadic_of_uniformCone_dyadic
references:
  - source: engelking
    locator: Problem 3.12.12 (dyadic spaces)
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [dyadic](../properties/dyadic.md), then $X$ is dyadic.

## Proof

Every closed $G_\delta$ subspace of a dyadic compactum is dyadic: if $f : \{0, 1\}^\kappa \to Z$ is a continuous surjection onto a Hausdorff space and $S \subseteq Z$ is closed and $G_\delta$, then $A = f^{-1}(S)$ is a closed $G_\delta$ subset of $\{0, 1\}^\kappa$, hence depends on a countable set of coordinates $J \subseteq \kappa$, and its projection to the Cantor set $\{0, 1\}^J$ is a nonempty compact metrizable space admitting a continuous surjection from $\{0, 1\}^{\mathbb{N}}$, which lifts to a continuous surjection from $\{0, 1\}^{\mathbb{N} \sqcup (\kappa \setminus J)}$ onto $A$ and thence onto $S$. In $C_u(X)$, the base $X \times \{1\}$ is the preimage of $\{1\}$ under the continuous height map $C_u(X) \to [0, 1]$, so it is a closed $G_\delta$ copy of $X$ and is therefore dyadic. $\blacksquare$
