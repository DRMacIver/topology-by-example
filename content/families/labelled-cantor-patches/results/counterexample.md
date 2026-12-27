---
name: 'A regular diagonal without a metrizable compression'
order: 23
status: lean
lean: TopologyByExample.FibrePatches.counterexample
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, paragraph following Theorem 2.2, author copy pp. 4–5'
    note: 'The paragraph poses the question for a regular Gδ diagonal and countable extent of the square.'
---
## Statement

There is a separable first countable locally compact Tychonoff
space with a regular $G_\delta$ diagonal such that the space
and its square have countable extent, but the space is not
submetrizable.

## Proof

Take the [separable carrier with upper lattice labels](../../../spaces/labelled-patches-upper-sample/index.md)
from the [two-carrier construction](realisations.md). The
[coordinate lemma](coordinates.md) gives countable local bases
of compact clopen sets on restriction to this closed carrier.
This gives local compactness and complete regularity, and the
coordinates separate points. The [regular diagonal](regular-diagonal.md)
is automatic. Richness gives [countable extent](../values/countable-extent.md)
and [countable extent of the square](square.md).

The [label space](../../../spaces/roy-lattice-upper/index.md) is
countable, connected and nontrivial. No metrizable space contains
a countable connected subset with two points, as is seen by taking
the distance from one of them. Thus the label space has no coarser
metrizable topology, and [reflection](reflection.md) gives the
same conclusion for the carrier. $\blacksquare$
