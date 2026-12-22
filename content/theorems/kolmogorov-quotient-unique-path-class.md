---
name: Unique path classes and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: unique-path-class
status: lean
lean: TopologyByExample.KolmogorovQuotient.uniquePathClass_iff
---
## Statement

A space has a [unique path class](../properties/unique-path-class.md)
for each pair of points if and only if its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

Both spaces are empty or both are nonempty. In the empty case the
condition is vacuous. In the nonempty case it is equivalent to
[simple connectivity](kolmogorov-quotient-simply-connected.md), which
passes both ways. $\blacksquare$
