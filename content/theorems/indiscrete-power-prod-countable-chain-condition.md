---
name: "Power-continuum indiscrete product preserves and reflects Countable chain condition"
kind: transfer
operator: indiscrete-power-prod
rule: iff-all
property: countable-chain-condition
status: lean
lean: TopologyByExample.IndiscreteProd.countableChainCondition_iff
---
## Statement

The [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X \times I_{2^{\mathfrak{c}}}$ has the property [Countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{2^{\mathfrak{c}}}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-countable-chain-condition.md). $\blacksquare$
