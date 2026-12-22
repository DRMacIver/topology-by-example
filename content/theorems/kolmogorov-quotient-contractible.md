---
name: The Kolmogorov quotient preserves and reflects contractibility
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: contractible
status: lean
lean: TopologyByExample.KolmogorovQuotient.contractible_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ is [contractible](../properties/contractible.md) if and only if $X$ is.

## Proof

The two spaces are
[homotopy equivalent](kolmogorov-quotient-homotopy-equivalence.md).
Thus either is homotopy equivalent to a point if the other is.
$\blacksquare$
