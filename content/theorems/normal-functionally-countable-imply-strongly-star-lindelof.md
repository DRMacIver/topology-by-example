---
name: Normal functionally countable spaces are strongly star-Lindelöf
kind: implication
hypotheses: [normal, functionally-countable]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.of_normal_functionallyCountable
---
## Statement

Every [normal](../properties/normal.md)
[functionally countable](../properties/functionally-countable.md) space is
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

For an open cover $\mathcal U$, choose a
[set $D$ with full star](separated-star-selection.md) meeting each
member at most once. The singleton closures of points of $D$ form a
[discrete family](discrete-closures-of-separated-set.md) of nonempty
closed sets. There is a
[locally constant surjection](discrete-family-closed-surjection.md)
from a closed subspace onto $D$ with the discrete topology.
Its domain is [functionally countable](functionally-countable-closed-subspaces.md),
so the [same holds for its image](functionally-countable-continuous-images.md).
Since a discrete space is [metrizable](discrete-implies-metrizable.md),
$D$ is [countable](functionally-countable-submetrizable-implies-countable.md).
$\blacksquare$
