---
name: An indiscrete double satisfies the countable chain condition iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: countable-chain-condition
status: lean
lean: TopologyByExample.IndiscreteDouble.countableChainCondition_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [satisfies the countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_2) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-countable-chain-condition.md). $\blacksquare$
