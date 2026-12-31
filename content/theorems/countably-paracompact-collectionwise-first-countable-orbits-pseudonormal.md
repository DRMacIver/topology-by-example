---
name: 'Pseudonormality from first countability and finite orbit height'
kind: implication
hypotheses: [countably-paracompact, collectionwise-hausdorff, first-countable, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_first_orbits
---
## Statement

Let $X$ be a [first countable](../properties/first-countable.md)
[countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space. If its homeomorphism group
is [torsion](../properties/torsion-homeomorphism-group.md) and has
[finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [pseudonormal](../properties/pseudonormal.md).

## Proof

Every point has a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md),
closed by $T_0$. The [first countability criterion](countably-paracompact-collectionwise-first-countable-pseudonormal-test.md)
therefore applies. $\blacksquare$
