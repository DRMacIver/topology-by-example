---
name: An indiscrete double is countably paracompact iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: countably-paracompact
status: lean
lean: TopologyByExample.IndiscreteDouble.countablyParacompactSpace_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [is countably paracompact](../properties/countably-paracompact.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_2) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-countably-paracompact.md). $\blacksquare$
