---
name: A fixed-point-free map of a dispersion cycle
kind: transfer
operator: dispersion-cycle
clauses:
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~result.fixed-point-property, arg1.subsingleton]
status: lean
lean: TopologyByExample.DispersionCycle.not_fixed
lean_proof: >-
  fun hc hd h0 ↦ by
    let := hc
    let := hd
    let := h0
    exact Classical.byContradiction (fun hn ↦ TopologyByExample.DispersionCycle.not_fixed hn h0)
---
## Statement

Let $X$ be a nondegenerate completely metrizable space with a
[dispersion point](../properties/has-dispersion-point.md).
The [dispersion cycle](../operators/dispersion-cycle.md)
admits a continuous self-map without a fixed point.

## Proof

On $L\cup R$ interchange $L(x)$ and $R(x)$ for every $x\in X$.
The two identifications are interchanged, so the prescriptions
agree at their common points. The map has no fixed point since
the two junctions are exchanged and all other points move to the
other copy.

Collapse the third copy to the triple junction before applying the
interchange. The resulting self-map is continuous by pasting on the
three closed copies. Its image lies in $L\cup R$, where it has no
fixed point.
