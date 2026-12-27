# Compact subspaces in products and sums

A space is k₁-Hausdorff when each compact subspace is Hausdorff.
A continuous injection into such a space suffices, by restricting
to compact sets. In a product every projection of a compact set is
compact, so the set maps continuously and injectively to the product
of these Hausdorff projections. The same argument works for arbitrary
powers. In a disjoint sum the traces on the two summands are compact.
They give disjoint open Hausdorff pieces. Recover the factors by
sections, using constant coordinates for a power.

For the product k-network estimate consider a compact set inside
an open set. Each point is in a basic rectangle inside that open set.
When the compact set itself is regular, the point has a compact
neighbourhood relative to the compact set inside this rectangle.
Project those pieces onto the coordinates, cover the projections by
finitely many network elements in the selected open coordinate sets,
then take rectangles. Finitely many pieces suffice. The same proof
gives cylinders for the power. Thus regularity of the full product
can be replaced by the k₁-Hausdorff hypothesis on its factors.

For a countable local network and the corresponding k-network apply the
same rectangles in a product of two chosen neighbourhoods. The converse
uses coordinate sections. For local separability and the other local
properties preserved under open surjections use the two projections.
The product of a space with the local countable chain condition and a
locally separable space has the local countable chain condition.
A Lindelöf neighbourhood times a σ-compact one is Lindelöf by writing
it as a countable union of products with a compact space.

The [compact subspace tests](../../../lean/TopologyByExample/Theorems/KOneHausdorff.lean)
give the separation hypothesis for the estimates for
[products](../../../lean/TopologyByExample/Cardinals/KNetworkMaps.lean)
and [powers](../../../lean/TopologyByExample/Cardinals/NetworkPowers.lean).
The [local product theorems](../../../lean/TopologyByExample/Theorems/LocalCountabilityProducts.lean)
use the corresponding neighbourhoods in the factors.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
