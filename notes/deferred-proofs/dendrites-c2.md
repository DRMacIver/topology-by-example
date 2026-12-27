# Recovering a dendrite from the hyperspace of at most two components

[TBE-OP-4210](../../lean/TopologyByExample/OpenProblems/Resolved/DendriteC2.lean)
assumes both dendrites have closed endpoint sets. This is the case cited as
Theorem 13 of Herrera-Carrasco, Illanes, López and Macías-Romero, *Topology
and its Applications* **156** (2009), 549–557, by A. Illanes, *Topology
Proceedings* **34** (2009), 77–96, Theorem 3.1, p. 84. The latter was
consulted directly. Its stronger conclusion for an arbitrary metric continuum
as the second space is beyond the catalogue statement.

The [proof](../../lean/TopologyByExample/Theorems/DendriteC2) uses the local
presence of a five-dimensional cube as an invariant. Let $S$ be the closure
of the branch points. The hyperspace members missing $S$ are exactly those
with a neighbourhood into which no five-cube embeds. Indeed the cell theorem
for TBE-OP-2047 would require five arms in at most two components, impossible
off the branch locus. In the opposite direction a neighbourhood of a member
meeting $S$ allows independent variations on three arms at a nearby branch
and two further variations in a disjoint region.

The connected components of this intrinsic open set are indexed by unordered
pairs of edges, allowing repeats. A member in one region lies in the indicated
edges and meets both. At a point in the closures of several regions, join two
of those regions when that point is nonisolated in their common closure.
A branch singleton is characterized by two tests. It is the entire intersection
of two region closures, and some incident region has mutually adjacent
neighbours. The first test leaves only singletons and pairs of branch points.
At a singleton adjacency means sharing an edge, so precisely the repeated-edge
regions pass the neighbour test. At a pair of distinct branch points changing
the chosen edge at either end gives two neighbours which fail to be adjacent.

Recover $S$ by closure in the copy of the singleton sets. The repeated-edge
regions recover the edges and their incidences with $S$. Extend the recovered
homeomorphism on $S$ over matched arcs. The edges form a null family, which
gives continuity at accumulation points. With no branches, the nontrivial
case reduces to arcs. The singleton case is detected by the size of the
hyperspace.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
