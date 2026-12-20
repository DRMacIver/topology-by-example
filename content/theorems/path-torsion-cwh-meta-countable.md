---
name: Local path connectedness, meta-Lindelöfness with finitely many exceptional points and torsion
kind: implication
hypotheses: [locally-path-connected, semilocally-simply-connected, finite-dimensional, aspherical, collectionwise-hausdorff, countable-homeomorphism-group, meta-lindelof, countably-metacompact]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_cwh_countable_meta_local
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md),
[locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md).
Suppose also that $X$ is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[meta-Lindelöf](../properties/meta-lindelof.md) and
[countably metacompact](../properties/countably-metacompact.md).
Assume its [homeomorphism group](../properties/countable-homeomorphism-group.md) is countable.
Then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Every singleton closure is compact. For a countable cover of
$\overline{\{x\}}$, add the complement to the ambient open sets
and take a point-finite refinement. The members containing $x$
cover the closure, proving countable compactness. For arbitrary
covers a point-countable refinement similarly gives a countable
subcover, which reduces to a finite one.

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
