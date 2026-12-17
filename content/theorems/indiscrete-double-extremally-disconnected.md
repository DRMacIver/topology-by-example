---
name: An indiscrete double is extremally disconnected iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: extremally-disconnected
status: lean
lean: TopologyByExample.IndiscreteDouble.extremallyDisconnected_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [is extremally disconnected](../properties/extremally-disconnected.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_2) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-extremally-disconnected.md). $\blacksquare$
