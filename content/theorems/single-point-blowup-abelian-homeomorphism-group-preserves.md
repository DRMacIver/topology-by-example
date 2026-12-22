---
name: "Single-point blow-up preserves abelian homeomorphism groups of $T_0$ spaces"
kind: transfer
operator: single-point-blowup
clauses:
  - [~arg1.t0, ~arg1.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.IndiscreteHomeo.one_abelian
lean_proof: "fun h0 h1 ↦ let _ := h0; let _ := h1; TopologyByExample.IndiscreteHomeo.one_abelian"
---
## Statement

If $X$ is [$T_0$](../properties/t0.md) and has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md), then so does its [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$.

## Proof

If $X$ is empty, so is the blow-up and there is nothing to prove. Otherwise let $x_0$ be the blown-up point and $x_0'$ its duplicate. Since $X$ is $T_0$, the only pair of distinct indistinguishable points in the blow-up is $x_0,x_0'$. So a homeomorphism $f$ preserves this pair, and elsewhere it agrees with a homeomorphism $g$ of $X$ which fixes $x_0$. Two such homeomorphisms commute off the pair because their maps $g$ commute, and on the pair because any two permutations of two points commute. $\blacksquare$
