---
name: Local path connectedness, submetacompactness with finitely many exceptional points and torsion
kind: implication
hypotheses: [locally-path-connected, semilocally-simply-connected, finite-dimensional, aspherical, collectionwise-hausdorff, countable-homeomorphism-group, submetacompact]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_cwh_countable_submeta_local
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md).
Suppose also that $X$ is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) and
[submetacompact](../properties/submetacompact.md).
Assume its [homeomorphism group](../properties/countable-homeomorphism-group.md) is countable.
Then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Every singleton closure is compact. For a cover of $\overline{\{x\}}$
by ambient open sets, add its complement. A refinement in which
only finitely many members contain $x$ gives a finite subcover,
since every open set meeting the closure contains $x$.

Only finitely many points have an indistinguishable partner, since
infinitely many disjoint pairs could be swapped independently, giving
uncountably many homeomorphisms. A compact singleton closure contains
a minimal nonempty closed set, by compactness and the chain condition
in Zorn's lemma. The points of this set are indistinguishable, so it
is a closed singleton or consists of exceptional points.

Collectionwise Hausdorffness separates any closed point from a closed
discrete set missing it. Adjoin the point to the set, expand by
disjoint open sets and take the union of the neighbourhoods belonging
to the original set.

Take a path connected open neighbourhood inside the given loop neighbourhood.
Conjugating by paths from its centre contracts loops based anywhere inside.
Apply the [finite exception criterion](aspherical-torsion-finite-exceptions.md). $\blacksquare$
