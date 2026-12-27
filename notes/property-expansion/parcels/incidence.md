# Intersections of closed sets and incidence spaces

An ultraconnected space has the finite intersection property for
nonempty closed sets. Intersect two of them by choosing a point in
each and taking a common specialization. The result is still closed.
This applies to closures of open sets, so the space is superconnected.
In particular the upper finite Vietoris construction has this property,
as the union of two finite sets specializes both.

For an infinite set of vertices place a further point under each
nonempty finite set of vertices. Vertices are isolated. The smallest
neighbourhood of each further point consists of that point and the
vertices of its set. Every finite family of nonempty opens has a common
point in the closures, since we may pick one vertex per open set and
take the point under the resulting finite set. In a variant with only
pairs and singletons this holds for two but fails for three distinct
vertices. Dense sets must contain every vertex and so are open. The
further points form a closed discrete set.

With uncountably many vertices, the cover by smallest neighbourhoods
has no countable subfamily with covering star. Pick a vertex outside
the countable union of the vertices for the chosen neighbourhoods.
The lower point for the singleton of this vertex belongs to only one
member of the cover, disjoint from all the chosen members. For the
same cover the closure of each member contains just its original
vertices among the vertices. Thus there is no countable subfamily
whose closures cover, and no countable subfamily with dense union.

See the [finite Vietoris construction](../../../lean/TopologyByExample/Spaces/UpperVietorisFinite.lean),
the [incidence topology](../../../lean/TopologyByExample/Spaces/FiniteIncidence.lean)
and the arguments for [intersections of closures](../../../lean/TopologyByExample/Spaces/FiniteIncidenceIntersections.lean)
and [open covers](../../../lean/TopologyByExample/Spaces/FiniteIncidenceCovers.lean).

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
