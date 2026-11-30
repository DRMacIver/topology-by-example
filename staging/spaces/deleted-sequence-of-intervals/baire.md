---
value: true
status: lean
lean: TopologyByExample.DeletedSequenceOfIntervals.baireSpace
---
Let $\iota$ be the identity map from $\mathbb{R}$ with the deleted sequence of intervals topology to
the Euclidean line. It is continuous, since every Euclidean open set is open, and it is surjective.

*Every nonempty open set $W$ contains a nonempty Euclidean open set.* First, $W$ contains a point
$y \ne 0$: if $0 \in W$, then $W \supseteq (-\varepsilon, \varepsilon) \setminus A$ for some
$\varepsilon > 0$, and this set contains $-\varepsilon/2$. Since
[away from $0$ the topology agrees with the Euclidean topology](results/euclidean-away-from-zero.md),
$W$ is a Euclidean neighbourhood of $y$, so its Euclidean interior $V$ is a nonempty Euclidean open
set with $V \subseteq W$. The preimage of $V$ under $\iota$ is $V$.

The Euclidean line is a Baire space, since it is completely metrizable and
[completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md).
So the space is a Baire space, by the theorem that
[a space mapping onto a Baire space so that nonempty open sets contain preimages of nonempty open sets is Baire](../../theorems/baire-continuous-surjection.md).
$\blacksquare$

Since the space is nonempty, it is of second category, by the theorem that
[a nonempty Baire space is of second category](../../theorems/baire-nonempty-implies-second-category.md).
