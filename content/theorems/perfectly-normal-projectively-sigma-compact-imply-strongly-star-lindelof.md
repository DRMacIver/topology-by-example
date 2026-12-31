---
name: Perfectly normal projectively σ-compact spaces are strongly star-Lindelöf
kind: implication
hypotheses: [perfectly-normal, projectively-sigma-compact]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.of_perfectlyNormal_projectivelySigmaCompact
---
## Statement

Every [perfectly normal](../properties/perfectly-normal.md)
[projectively σ-compact](../properties/projectively-sigma-compact.md)
space is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

Choose a [set $D$ with full star](separated-star-selection.md) meeting
each member of the given open cover at most once. Its singleton closures
form a [discrete family](discrete-closures-of-separated-set.md) of nonempty
closed sets. Thus a closed subspace admits a
[locally constant surjection](discrete-family-closed-surjection.md) onto $D$.

By perfect normality this closed subspace is a
[$G_\delta$](perfectly-normal-iff-normal-closed-g-delta.md), so it
[inherits projective σ-compactness](projective-closed-gdelta-normal.md).
Give $D$ the discrete topology. The surjection is continuous, so
$D$ is [projectively σ-compact](projective-selection-continuous-images.md)
and hence [countable](projectively-sigma-compact-discrete-implies-countable.md).
$\blacksquare$
