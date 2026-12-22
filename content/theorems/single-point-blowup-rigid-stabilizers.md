---
name: "Single-point blow-up of a rigid space has a trivial stabilizer"
kind: transfer
operator: single-point-blowup
clauses:
  - [~arg1.rigid, ~result.nontrivial-point-stabilizers]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.IndiscreteHomeo.one_trivial_stabilizer
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.one_trivial_stabilizer"
---
## Statement

If $X$ is nonempty and [rigid](../properties/rigid.md), then its [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ does not have [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Let $x_0$ be the blown-up point and $x_0'$ its duplicate. A rigid space is $T_0$, since transposing two indistinguishable points is a homeomorphism. So $x_0,x_0'$ is the only pair of distinct indistinguishable points of the blow-up, and every homeomorphism preserves it. It therefore induces a homeomorphism of $X$, which is the identity. Hence the only homeomorphisms of the blow-up are the identity and the transposition of $x_0$ and $x_0'$. Only the identity fixes $x_0$. $\blacksquare$
