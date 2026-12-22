---
name: Invariant summands detected by their Kolmogorov quotients
kind: general
concerns: {properties: [t0], operators: [sum, kolmogorov-quotient]}
status: lean
lean: TopologyByExample.HomeoGroups.sum_invariant_of_quotient
---
## Statement

Write $QX$ for the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$. If every homeomorphism of the [sum](../operators/sum.md)
$QX\sqcup QY$ preserves both summands, the same holds for
$X\sqcup Y$.

## Proof

The natural map $X\sqcup Y\to QX\sqcup QY$ is the
[quotient map of the sum](sum-kolmogorov-quotients.md).
Every homeomorphism preserves indistinguishability and hence induces
a homeomorphism of the quotient. The latter preserves the two
summands by hypothesis. Thus the original homeomorphism preserves
their inverse images, namely $X$ and $Y$. $\blacksquare$
