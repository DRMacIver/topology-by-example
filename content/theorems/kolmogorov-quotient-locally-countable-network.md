---
name: The Kolmogorov quotient and neighbourhoods with countable networks
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: locally-countable-network
status: lean
lean: TopologyByExample.KolmogorovQuotient.locallyCountableNetwork_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
[locally has a countable network](../properties/locally-countable-network.md)
if and only if $X$ does.

## Proof

An open set of $X$ is a union of indistinguishability classes, hence
the inverse image of its open image in the quotient. The quotient map
is therefore an inducing surjection. Such maps
[preserve and reflect the existence of neighbourhoods with countable networks](local-networks-inducing-surjections.md).
$\blacksquare$
