---
name: Fixed points on a double away from a dispersion point
kind: transfer
operator: dispersion-double
clauses:
  - [~arg1.t1, ~arg1.has-dispersion-point, ~arg1.fixed-point-property, arg1.subsingleton, result.fixed-point-property]
status: lean
lean: TopologyByExample.DispersionDouble.fixedPoint
lean_proof: >-
  fun hT hD h0 ↦ by
    let := hT
    let := hD
    let := h0
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.DispersionDouble.fixedPoint hn)
---
## Statement

Let $X$ be a nondegenerate [$T_1$ space](../properties/t1.md) with a
[dispersion point](../properties/has-dispersion-point.md) $p$.
If $X$ has the [fixed-point property](../properties/fixed-point-property.md),
so does its [double](../operators/dispersion-double.md).

## Proof

Let $f$ be a continuous self-map of the double. Choose a copy
containing $f(g)$, where $g$ is the gluing point. Restrict $f$ to
that copy and compose with the retraction collapsing the other copy
to $g$. The composite has a fixed point $x$. If $x\ne g$, its fibre
under the retraction is a singleton, so $f(x)=x$. If $x=g$, the
retraction already fixes $f(g)$ and again $f(x)=x$.
