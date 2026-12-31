---
name: The Kolmogorov quotient and local Lindelöfness
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: locally-lindelof
status: lean
lean: TopologyByExample.KolmogorovQuotient.locallyLindelofSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [locally Lindelöf](../properties/locally-lindelof.md) if and only if $X$ is.

## Proof

Every open set of $X$ contains the entire equivalence class of each
of its points. Its image under the quotient map is therefore open and
has the given set as inverse image. Apply
[invariance of local Lindelöfness under inducing surjections](local-networks-inducing-surjections.md).
$\blacksquare$
