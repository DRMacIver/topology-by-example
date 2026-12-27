# Covering and cofinal families

Use an infinite minimum throughout. A compact cover tests points, while a
cofinal family of compact sets tests every compact subset. A cofinal family
covers, and an open cover restricts to a finite subcover on each member of a
compact cover. Thus the Lindelöf degree is at most the compact covering
number, which is at most the cofinality of the compact subsets. In a weakly
locally compact space use interiors of compact neighbourhoods as the open
cover. Finite unions of the corresponding compact sets in a small subcover
are cofinal. In an anticompact space use finite sets and count their points.

For a sum, restrict to the clopen summands. For the reverse direction take
unions of images of two compact sets. For a product take all compact
rectangles. Projecting compact sets gives the converse for nonempty products.
Use the image of each compact set for a continuous surjection, requiring
compact lifts for the cofinal version. These arguments apply with no
Hausdorff hypothesis. For the character of the point at infinity use the
Hausdorff case, so that complements of compact sets really are open.

A countable compact cover gives σ-compactness. A countable cofinal family
gives hemicompactness even in the empty space since it must contain a bound
for the empty compact set. Both converses take the range of a sequence.
For the rationals compare the library calculation of the cofinality with
the dominating number. On Baire space compact sets are pointwise bounded,
and boxes defined by pointwise bounds are compact. Finite modifications
of an eventually dominating family suffice.

The weak and almost Lindelöf degrees use respectively density of a union
and coverage by the individual closures. Regularity allows shrinking each
open set around every point, so the latter degree then equals the Lindelöf
degree. A maximal disjoint open refinement bounds the former degree by
cellularity. For sums, the two clopen pieces compute both tests separately.
For continuous images use preimages of members of a cover and the fact
that a continuous map takes the closure into the closure of the image.

For a locally finite family choose neighbourhoods meeting finitely many
members. Select interiors covering the space using the Lindelöf degree.
The union of the corresponding finite sets of indices contains all indices
of nonempty members. For open families a dense union already suffices, so
the weak degree gives the bound. Use a precise locally finite refinement
in a paracompact space. For a σ-locally finite base, network or k-network,
sum the bounds over the layers.

For a product with a quasi-H-closed factor choose a rectangle around each
point. Over a fixed point of the other factor select finitely many rectangles
whose vertical sides have dense union. Intersect the horizontal sides and
use the weak or almost covering test on the resulting open cover of the
first factor. The closure of a rectangle contains the product of closures,
and a finite union of closures is closed.

For compact families see [maps and constructions](../../../lean/TopologyByExample/Cardinals/CompactNumberMaps.lean),
[the point at infinity](../../../lean/TopologyByExample/Cardinals/CompactAtInfinity.lean)
and [the two computations](../../../lean/TopologyByExample/Cardinals/CompactExamples.lean).
The covering estimates use the [weak degrees](../../../lean/TopologyByExample/Cardinals/WeakCoverDegrees.lean),
[locally finite families](../../../lean/TopologyByExample/Cardinals/LocallyFiniteDegrees.lean)
and [products](../../../lean/TopologyByExample/Cardinals/MixedCoverProducts.lean).

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
