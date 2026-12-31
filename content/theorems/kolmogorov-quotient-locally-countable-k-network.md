---
name: The Kolmogorov quotient and neighbourhoods with countable $k$-networks
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: locally-countable-k-network
status: lean
lean: TopologyByExample.KolmogorovQuotient.locallyCountableKNetwork_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
[locally has a countable $k$-network](../properties/locally-countable-k-network.md)
if and only if $X$ does.

## Proof

Every open set of $X$ contains the entire equivalence class of each
of its points. It is therefore the inverse image of an open set under
the quotient map. Apply the
[invariance of neighbourhoods with countable $k$-networks under inducing surjections](local-networks-inducing-surjections.md).
$\blacksquare$
