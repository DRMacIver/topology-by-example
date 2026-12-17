---
name: "Countable indiscrete product preserves and reflects Countable chain condition"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: countable-chain-condition
status: lean
lean: TopologyByExample.IndiscreteProd.countableChainCondition_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X \times I_{\aleph_0}$ has the property [Countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{\aleph_0}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-countable-chain-condition.md). $\blacksquare$
