# Successive orders of stars

The uncompleted work is recorded in
[the four-od note](../../open-problems-survey/literature-constructions.md).
The primary proof is Hoehn and Maldonado-Garcia, arXiv:2506.11979v1,
Definitions 4.1, 6.2, 7.2 and Theorem 7.1. The theorem in the preprint
starts at n = 3. Our argument must also handle n = 2 for 2048.
No plane embedding is required by the catalogue.

## Existing results

The library already extracts a combinatorial cover of a marked graph
from an open star cover of small oscillation. It already supplies
arbitrarily fine star covers for maps into a star, as well as the
compression of coloured walks. The old three-ray parity argument
recovers marks after a single expansion. Projection maps of a limit
of surjective bonds on the four-od already give the positive part of
Young's statement.

## The space parcel

Use the union of n+1 coordinate intervals with radius measured from 0
to 2. A single self-map sends the common initial point to radius 2 on
leg 0. On input leg i it visits the centre and then, in order, the
points of radii 2−i/n on legs 1 through n, returning to the centre
after each. The last part travels outward along leg 0, preserving
radius on [1,2]. Each traversal is a homeomorphism onto its image.
The worker owns this map, its parametrisations, the inverse limit and
the proof that each proper nondegenerate subcontinuum is an arc.
Truncated traversals need only have a full leg after further iteration.
At a turn a small interval need not already contain a whole traversal.

## Repeated marking and obstruction

The coordinator owns the obstruction and adapters. On each marked
edge, record an origin and a point on leg i of radius 1+t. Applying
the bond to this interval traverses the word just described and ends
at radius 1+t on leg 0. Subdivide the edge accordingly. The odd
positions are origins, and the internal even positions have mutually
distinct positive colours. The old vertices all have colour 0. This
gives marked graphs of arbitrary depth on the same topological star.

Suppose a combinatorial cover by n rays exists. At any given odd
position, if its two neighbouring colours and a third prescribed
colour all occur around it, its image must be the hub. At the hub some
colour in 0 through n is missing among its neighbours. Thus one can
choose an internal even position q which is always mapped off the hub
and at which every word passes straight. Indeed if the hub is an
origin, choose a positive colour missing at the hub or adjacent in the
word to the missing colour 0. If the hub has a positive colour, choose
any different internal colour. A reversal at q would give three
distinct neighbours at a single odd vertex. This choice works for
n = 2 as well.

At q the radial condition distinguishes different input legs. For
each leg i, put parity one on the outward target edges from q-vertices
marked by leg i, and zero everywhere else. Each word for i traverses
one such edge and all other words traverse none. The parity integrated
along a ray from the hub is well defined. On the connected old graph
it differs from the indicator of the old colour i by a constant.
Consequently coincidences of old vertices respect their old colours.

Compress unmarked vertices on the rays, merging the innermost origins
with the hub if the hub itself is unmarked. Internal points of words
avoid old vertices. Each old edge therefore becomes an edge again.
A straight passage off the compressed hub was straight at the same
old vertex before compression, so the radial condition persists.
Iterating down to the initial star contradicts the bound of n
neighbours at every target vertex. Finally push a small open star
cover of the inverse limit down to a late stage by taking points
whose entire projection fibre is in a given member. This avoids
any choice of continuous sections.

The targets are 3324, its consequence 2035, and the full hierarchy
2048. The equivalent 4227 already has its award.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
