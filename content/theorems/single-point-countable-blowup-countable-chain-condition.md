---
name: "Countable single-point indiscrete blow-up preserves and reflects Countable chain condition"
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: countable-chain-condition
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.countableChainCondition_iff
---
## Statement

The [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md) $\operatorname{BlowUp}_1^{\aleph_0}(X)$ has the property [Countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ does.

## Proof

The retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1^{\aleph_0}(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-countable-chain-condition.md). $\blacksquare$
