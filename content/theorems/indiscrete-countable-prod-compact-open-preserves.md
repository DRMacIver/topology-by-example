---
name: "Countable indiscrete product preserves compact-open homeomorphism groups of $T_0$ spaces"
kind: transfer
operator: indiscrete-countable-prod
clauses:
  - [~arg1.t0, ~arg1.compact-open-homeo-group, result.compact-open-homeo-group]
status: lean
lean: TopologyByExample.compactOpenHomeoGroup_prod_of_indiscreteTopology
lean_proof: "fun h0 h1 ↦ let _ := h0; let _ := h1; TopologyByExample.compactOpenHomeoGroup_prod_of_indiscreteTopology"
---
## Statement

If $X$ is [$T_0$](../properties/t0.md) and has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md), then so does its [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X\times I_{\aleph_0}$.

## Proof

Suppose $X$ is $T_0$. Let $p$ be the natural map from $X\times I_{\aleph_0}$ to $X$. It induces the topology of $X\times I_{\aleph_0}$, so two points there are indistinguishable exactly when they have the same image. Hence every homeomorphism $h$ of $X\times I_{\aleph_0}$ induces a homeomorphism $g$ of $X$ with $g\circ p=p\circ h$. The map $h\mapsto g$ is continuous for the compact-open topologies, since $p$ has a continuous section. Because $p$ induces the topology of the product, a map into the homeomorphism group of the product is continuous as soon as its composite with $h\mapsto g$ is. That composite turns composition and inversion into composition and inversion for $X$, which are continuous. $\blacksquare$
