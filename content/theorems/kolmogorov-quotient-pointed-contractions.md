---
name: The Kolmogorov quotient preserves and reflects pointed contractions
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: pointed-contractions
status: lean
lean: TopologyByExample.KolmogorovQuotient.pointed_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ admits [pointed contractions at every point](../properties/pointed-contractions.md)
if and only if $X$ does.

## Proof

Each point of $X$ admits a pointed contraction
[exactly when its image does](pointed-contraction-kolmogorov-quotient.md),
and every point of the quotient has a representative. $\blacksquare$
