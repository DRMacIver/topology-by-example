# Open covers of families of sets

See [the finite power formula](../../../lean/TopologyByExample/Cardinals/CoverPowers.lean),
[images and embeddings](../../../lean/TopologyByExample/Cardinals/CoverDegreeMaps.lean),
[sums and products](../../../lean/TopologyByExample/Cardinals/CoverDegreeProducts.lean)
and [the k-network estimates](../../../lean/TopologyByExample/Cardinals/KNetworkMaps.lean).

Use the least infinite bound on the subfamilies
needed to preserve the covering test. Ordinary covers test points, ω-covers
test all finite sets and k-covers test compact sets. Allowing covers containing
the whole space makes no difference since a single member then suffices.

An open neighbourhood of the finite power of a compactum contains the same
power of a single open neighbourhood. Induct on the exponent using the tube
lemma on the first coordinate and the remaining product, then intersect
the two neighbourhoods. Given an open cover of a finite power, apply this
to the union of a finite subcover on each compact power. The resulting
open neighbourhoods form a k-cover. Thinning it therefore bounds the
Lindelöf degree of each finite power by the k-Lindelöf degree. Testing
only finite compacta gives the same conclusion for the ω-Lindelöf degree.
Conversely, the powers of members of an ω-cover cover each finite power.
Take the union of the chosen subfamilies over the exponents. This gives
the supremum formula for ω-covers. Taking coordinate projections and
their finite union before applying the same tube lemma yields stability
of both degrees under nonzero finite powers.

A k-network has a family of finite unions that covers each compact set
within any prescribed open neighbourhood. The family is small enough to
select one member of a given k-cover above each eligible union. An ordinary
network gives the same argument on finite sets. In locally compact spaces
with a base of compact neighbourhoods the interiors of finite unions from
a k-network form an open base. In anticompact spaces a network already
serves as a k-network. Restrict networks by inverse images along embeddings,
take unions on sums and use rectangular networks in regular products.

For a continuous map pull a cover back, thin it, then return to the original
members. For ω-covers lift finite sets through a surjection. For k-covers
assume compact lifts. Closed subspaces use extensions of open sets
containing the entire complement. For k-covers on a sum of two nonempty
spaces use the compact rectangles in their product. For the converse the
product is a retract of the square of the sum. Be careful with ω-covers,
whose finite-set tests do not automatically extend to compact rectangles.
Use the finite power formula instead.

For a regular product, each point of a compact set in an open set lies in
a basic cylinder inside the open set. Shrink once to a closed neighbourhood,
intersect with the compact set, then project to each of the finitely many
coordinates. Finite unions of network members in these coordinates suffice.
By compactness finitely many such cylinders suffice. If both the number of
coordinates and the size of the network are bounded by an infinite cardinal,
so is the number of cylinders. A nonzero power contains the diagonal copy
and retracts onto it by a coordinate projection.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
