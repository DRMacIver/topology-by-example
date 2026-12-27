# Neighbourhoods and global size bounds

Use the existence of a neighbourhood at each point throughout. This has
the open-neighbourhood formulation for second countability, separability,
the countable chain condition and countable networks, since each passes to
open subspaces. For Lindelöf and σ-compact neighbourhoods, allow the
neighbourhood to be closed. In regular spaces these neighbourhoods can
be chosen inside any prescribed open neighbourhood by shrinking once and
using closed heredity.

The [local estimates](../../../lean/TopologyByExample/Cardinals/LocalDegrees.lean)
and the [k-network bound](../../../lean/TopologyByExample/Cardinals/LocalKNetworks.lean)
combine small families on neighbourhoods into a single family on the space.
Choose one neighbourhood at each point and
use the interiors as an open cover. Select at most the Lindelöf degree many
for a subcover. Take the union of bases restricted to these interiors, of
networks or of families of compact sets covering the neighbourhoods. This
bounds respectively the weight, network weight or compact covering number
by the Lindelöf degree under the corresponding local hypothesis. Each
reverse inequality is already known. For local countable k-networks
in a regular space, first shrink to closed neighbourhoods. Each compact
set is covered by finitely many interiors and intersects each of the
corresponding closed neighbourhoods in a compact set. Thus the union of
the chosen networks works for compact sets as well. In the separable case the weak
Lindelöf degree suffices to select interiors with dense union. Taking a
countable dense subset in each corresponding neighbourhood gives the
bound for density. For the countable chain condition restrict any disjoint
open family to those neighbourhoods. Countably many members meet each
one and every member meets at least one. This bounds cellularity by the
weak Lindelöf degree.

Use images of neighbourhoods under open continuous surjections, preimages
under embeddings of the appropriate kind, and rectangles in products.
For locally second countable spaces the image map restricted to an open
neighbourhood is again open. A neighbourhood of a point in a countable
power contains a cylinder with a free tail. The projection of this
neighbourhood to the tail is onto the entire power. Use the image
theorem for the global property on the neighbourhood. In a sum each
summand is open and closed. In a closed extension a neighbourhood gains
one point. In an open extension the new point requires the whole space
as its neighbourhood.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
