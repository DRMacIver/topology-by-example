---
name: Countability of the clopen sets of a Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countably-many-clopen-sets
status: lean
lean: TopologyByExample.KolmogorovQuotient.countablyManyClopenSets_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
has [countably many clopen sets](../properties/countably-many-clopen-sets.md)
if and only if $X$ does.

## Proof

Every open set of $X$ is a union of classes of indistinguishable
points. Thus the quotient map induces the topology of $X$ and
[taking inverse images gives a bijection on clopen sets](clopens-and-sigma-compact-neighbourhoods-under-inducing-surjections.md).
$\blacksquare$
