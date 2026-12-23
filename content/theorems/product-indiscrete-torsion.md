---
name: Torsion homeomorphism groups after adjoining a finite indiscrete factor
kind: transfer
operator: product
clauses:
  - [~arg1.t0, ~arg1.torsion-homeomorphism-group, ~arg2.finite, ~arg2.indiscrete, result.torsion-homeomorphism-group]
exchange: true
status: lean
lean: TopologyByExample.ClassSize.torsion_prod
lean_proof: "fun _ _ _ _ ↦ TopologyByExample.ClassSize.torsion_prod (fun _ _ _ ↦ Inseparable.all _ _)"
---
## Statement

If $X$ is [T₀](../properties/t0.md) with
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and $Y$ is finite and [indiscrete](../properties/indiscrete.md),
then $X\times Y$ has torsion homeomorphism group.

The same holds with the two factors exchanged.

## Proof

There is at most one class of topologically indistinguishable points
in $Y$, so the [product theorem for distinct class sizes](product-distinct-class-sizes-torsion.md)
applies.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
