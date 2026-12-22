---
name: The two-pole extension preserves and reflects the fixed-point property
kind: transfer
operator: two-pole-extension
rule: iff-all
property: fixed-point-property
status: lean
lean: TopologyByExample.TwoPoleExtension.fixedPointProperty_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ has the
[fixed-point property](../properties/fixed-point-property.md) if and only
if $X$ does.

## Proof

Every point of the [open copy of $X$](two-pole-extension-open-embedding.md)
specialises to both poles, and each pole is closed. Thus a continuous
self-map of $S(X)$ taking a point of $X$ to a pole must fix that pole.
Otherwise it maps $X$ into itself. A fixed point of the restriction is
a fixed point of the original map.

Conversely, any fixed-point-free continuous self-map of $X$ extends
to one of $S(X)$ by interchanging the poles. The extension is continuous
since an open set containing a pole contains all of $X$.
$\blacksquare$
