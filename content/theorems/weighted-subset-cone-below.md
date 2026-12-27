---
name: Every point below the apex of the weighted subset cone is pseudo-unstable
kind: general
concerns:
  properties: [compact, connected, metrizable]
status: lean
lean: TopologyByExample.WeightedSubsetCone.pseudoAvoids_below
---
## Statement

Let $C$ be a nondegenerate compact connected metric space with a point
$p$. In the [weighted subset cone](weighted-subset-cone.md) $X_0$,
every point below the apex is
[pseudo-unstable](pseudo-unstable-point-criterion.md).

## Proof

Let $y$ have height less than one and support $K$. Write $f_c$ for
the [insertion map](weighted-subset-cone-insertion.md) with parameter
$c\in C$. For any $\varepsilon>0$ the uniform $\varepsilon$-ball
about the identity contains all $f_c$ for $c$ in some neighbourhood
of $p$, by joint continuity and compactness of $X_0$. This
neighbourhood contains a [nondegenerate subcontinuum](local-subcontinuum.md)
$D$ through $p$.

The distances of points of $D$ from $p$ include a nondegenerate
interval starting at zero by connectedness. By
[admissibility](weighted-sets-closed.md), $K$ has only finitely many
points at distances greater than any fixed positive threshold.
Taking this threshold inside the interval shows that some
$c\in D$ lies outside $K$. Then $f_c$ misses $y$, since all its
outputs below the apex have $c$ in their supports.

The image of $D$ under $c\mapsto f_c$ is compact and connected and
contains the identity and this map missing $y$. The
[small connected family criterion](pseudo-unstable-point-criterion.md)
gives the conclusion. $\blacksquare$
