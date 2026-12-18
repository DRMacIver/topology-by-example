---
name: A single-point indiscrete blow-up satisfies the countable chain condition iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: countable-chain-condition
status: lean
lean: TopologyByExample.SinglePointBlowUp.countableChainCondition_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [satisfies the countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ does.

## Proof

The canonical retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-countable-chain-condition.md). $\blacksquare$
