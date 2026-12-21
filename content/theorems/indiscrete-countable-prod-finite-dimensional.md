---
name: "Countable indiscrete product preserves and reflects finite-dimensional"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: finite-dimensional
status: lean
lean: TopologyByExample.IndiscreteProd.finiteDimensionalSpace_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X \times I_{\aleph_0}$ has the property [finite-dimensional](../properties/finite-dimensional.md)
if and only if $X$ does.

## Proof

The open sets of $X \times I_{\aleph_0}$ are precisely the saturated sets $V \times I$ with $V \subseteq X$ open, so the covering dimensions of $X \times I_{\aleph_0}$ and $X$ agree via the Kolmogorov quotient. $\blacksquare$
