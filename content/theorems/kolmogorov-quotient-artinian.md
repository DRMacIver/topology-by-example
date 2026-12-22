---
name: Artinian spaces and their Kolmogorov quotients
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: artinian
status: lean
lean: TopologyByExample.ArtinianSpace.separationQuotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [Artinian](../properties/artinian.md) if and only if $X$ is.

## Proof

Open sets are unions of classes of topologically indistinguishable points.
Taking preimages under the quotient map therefore gives an order isomorphism
between the open sets of the quotient and those of $X$. In particular, it
preserves and reflects minimal members of families of open sets.
$\blacksquare$
