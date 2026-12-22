---
name: "Double-power-continuum blow-up preserves compact-open homeomorphism groups of $T_0$ spaces"
kind: transfer
operator: single-point-super-blowup
clauses:
  - [~arg1.t0, ~arg1.compact-open-homeo-group, result.compact-open-homeo-group]
status: lean
lean: TopologyByExample.IndiscreteHomeo.blowUp_compactOpen
lean_proof: "fun h0 h1 ↦ let _ := h0; let _ := h1; TopologyByExample.IndiscreteHomeo.blowUp_compactOpen"
---
## Statement

If $X$ is [$T_0$](../properties/t0.md) and has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md), then so does its [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md) $\operatorname{BlowUp}_1^{2^{2^{\mathfrak c}}}(X)$.

## Proof

Suppose $X$ is $T_0$. Let $p$ be the natural map from $\operatorname{BlowUp}_1^{2^{2^{\mathfrak c}}}(X)$ to $X$. It induces the topology of $\operatorname{BlowUp}_1^{2^{2^{\mathfrak c}}}(X)$, so two points there are indistinguishable exactly when they have the same image. Hence every homeomorphism $h$ of $\operatorname{BlowUp}_1^{2^{2^{\mathfrak c}}}(X)$ induces a homeomorphism $g$ of $X$ with $g\circ p=p\circ h$. Here $p$ is the retraction onto $X$, and it has a continuous section. So $h\mapsto g$ is continuous for the compact-open topologies. Because $p$ induces the topology of the blow-up, a map into its homeomorphism group is continuous as soon as its composite with $h\mapsto g$ is. That composite turns composition and inversion into composition and inversion for $X$, which are continuous. $\blacksquare$
