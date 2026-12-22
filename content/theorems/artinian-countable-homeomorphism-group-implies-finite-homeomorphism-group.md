---
name: A countable homeomorphism group of an Artinian space is finite
kind: implication
hypotheses: [artinian, countable-homeomorphism-group]
conclusion: finite-homeomorphism-group
status: lean
lean: TopologyByExample.ArtinianSpace.finite_homeomorphism_group
---
## Statement

If an [Artinian space](../properties/artinian.md) has a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md),
then the [group is finite](../properties/finite-homeomorphism-group.md).

## Proof

Each orbit meets
[only finitely many classes of topologically indistinguishable points](artinian-orbit-indistinguishability-classes.md).
Each class is finite, since
[only finitely many points have indistinguishable partners](countable-homeomorphism-group-finite-inseparable-points.md).
Thus every orbit is finite. The space is
[Alexandrov](artinian-implies-alexandrov.md), so the conclusion follows
from the [finite orbit criterion](alexandrov-countable-group-finite-point-orbits.md).
$\blacksquare$
