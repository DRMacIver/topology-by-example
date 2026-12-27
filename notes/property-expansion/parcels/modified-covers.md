# Covers in the Gδ modification and bounds for almost covers

Pulling back a cover by Gδ sets along a continuous map gives a subfamily
of size at most the Gδ Lindelöf degree of the source covering the range.
Use the two injections and take the union for the upper bound on a
binary sum. In a closed subspace lift each Gδ to an ambient Gδ. Add the
open complement of the subspace to each lifted set and thin the
resulting cover. This works more generally for a map inducing the source
topology whose image is closed. Take the empty cover separately.
Modification once gives a P-space, so applying it twice has no further
effect. When all singletons are Gδ the modification is discrete.

For an arbitrary family of open sets, choose one member for each distinct
interior of a closure. Its closure covers every member in that class.
Thus the number of regular open sets bounds the almost hereditary degree.
In a hyperconnected space a single nonempty member is enough. More
generally, when no infinite disjoint family of nonempty open sets exists,
a maximal disjoint refinement has only finitely many members. Choosing
one original open for each gives a cover by finitely many closures.

The [modified degree](../../../lean/TopologyByExample/Cardinals/GDeltaLindelof.lean)
and [transfer proofs](../../../lean/TopologyByExample/Cardinals/GDeltaCoverMaps.lean)
treat $G_\delta$ covers. The [regular open estimate](../../../lean/TopologyByExample/Cardinals/AlmostHereditaryRegularOpens.lean)
bounds the almost hereditary degree for arbitrary families.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
