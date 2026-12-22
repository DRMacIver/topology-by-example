---
name: A finite homeomorphism group descends to the Kolmogorov quotient of an Artinian space
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.artinian, ~arg1.finite-homeomorphism-group, result.finite-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_artinian_quotient
lean_proof: "fun ha hf ↦ @TopologyByExample.HomeoGroups.finite_of_artinian_quotient X t ha hf"
---
## Statement

If an [Artinian](../properties/artinian.md) space has a
[finite homeomorphism group](../properties/finite-homeomorphism-group.md),
so does its [Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Only [finitely many points](countable-homeomorphism-group-finite-inseparable-points.md)
have a distinct topologically indistinguishable partner. Thus all
fibres of the quotient map are finite and only finitely many have
more than one point. The quotient is
[Artinian](kolmogorov-quotient-artinian.md) and T₀, so the
[finite group criterion](indiscrete-fibres-finite-group.md) applies.
$\blacksquare$
