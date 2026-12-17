---
name: An indiscrete double is path connected iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: path-connected
status: lean
lean: TopologyByExample.IndiscreteDouble.pathPreconnectedSpace_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [is path connected](../properties/path-connected.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_2) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-path-connected.md). $\blacksquare$
