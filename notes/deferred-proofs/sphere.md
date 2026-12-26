# Fixed points on compact metrizable spaces

The target is Pestov's Question 14, TBE-OP-1977. We use the hypothesis on an
arbitrary metric space exactly as it occurs in the catalogue. We never assume
that a group element close to the identity acts nearly trivially.

## Extending all partial isometries at once

The argument for Solecki's theorem adapts the graph construction in
[Hubička, Konečný and Nešetřil, §§3–4](https://arxiv.org/abs/1807.10976).
Start with every positive distance of a finite metric space between every
pair of distinct vertices, allowing several lengths per pair. A partial
isometry now extends to a permutation preserving the labelled graph.

Suppose walks of at most n steps cannot undercut an edge. For each ordered
pair of vertices u,v and length r of an edge between them, call a vertex z
active when there are no edges uz and zv of total length at least r.
Both endpoints are active. Lift vertices by a bit for each such coordinate.
Retain an edge if at every coordinate active at both ends the bits differ
precisely when it is the designated edge. A metric copy lifts by setting
the bit at u if u and v occur in the copy at distance r and setting the
other bits to zero. In that case the triangle inequality makes all other
points of the copy inactive. A permutation on the old graph acts on the
coordinates. At a given coordinate flip all the active bits if necessary
to match a prescribed partial isometry. The prescribed points agree on
whether the flip is needed, by the rule for retaining an edge.

Every shorter walk of n+1 steps violating the edge bound would project
to one whose every vertex is active at the long edge. Indeed each of the
two proper subwalks to an interior vertex bounds every edge between its
endpoints. Hence all bits along this walk agree, contradicting the rule
at the long edge. The case n=0 already removes parallel edges of different
lengths. After finitely many lifts the lower bound on the positive lengths
rules out any further shortcuts. The path metric capped at one preserves
the original distances and all the lifted symmetries.

## A pointwise neighbourhood

The files in `Theorems/UrysohnSphere/Continuity` use the generic tuple
argument of [Kechris and Rosendal](https://arxiv.org/abs/math/0409567)
and the countable reduction of [Sabok](https://arxiv.org/abs/1312.5141).
Let W be symmetric, contain the identity and cover the group by countably
many left translates. If its tenth power contains no finite pointwise
stabilizer, take a countable dense set closed under the covering translations,
the witnesses of failure and the finite extension and amalgamation operations.
Isometries of this set extend uniquely by completeness.

On the countable set, extend finite specifications successively, exhausting
both domains and images. A generic tuple has finite orbits and realizes
every finite extension over an invariant finite set. Back and forth
conjugates two such tuples agreeing there by an isometry fixing that set.
The finite extension theorem and free metric amalgamation ensure that
comeagrely many choices of the next isometry preserve genericity.
A diagonal construction now avoids the countable cover. At each stage
one can adjoin a generic coordinate in W or one outside its fifth power
agreeing on the frozen finite set. A conjugator agreeing with the previous
requirements cannot come from the next translate for both choices.
Taking the limit contradicts the cover.

Thus W to the tenth power contains the stabilizer of some finite A.
A Baire argument gives w in W such that triangles with two distinct points
in A and one in wA have strict inequalities, with positive cross distances.
The density argument duplicates a finite configuration with mixed distances
r+(1−r)d for arbitrarily small positive r. For p moving A sufficiently little,
place a copy of wA with its given distances to both A and pA. Homogeneity
factors p through two stabilizers of A and one of wA. This gives exponent
10+12+10=32.

## Concentration and compactness

Put a compatible metric on the compact space X. The set of elements moving
every point at most r is symmetric. The space of continuous self-maps is
second countable. Choose a countable dense set among the inverse action
maps. If the inverse maps for g and k are r-close, applying them to gx
shows that k⁻¹g moves x at most r. The displacement set thus covers the
group by countably many left translates. The triangle inequality bounds
the displacement in its 32nd power by 32r. The preceding result gives
uniformly small displacement for all isometries moving a suitable finite
set sufficiently little.

For a finite list of isometries, put that finite set and all its inverse
images in a common finite extension B. Let H be the finite isometry group
of B. Give Bⁿ the average metric and embed it in the sphere. Each word
in Hⁿ twists the diagonal of B and yields a global isometry by homogeneity.
Apply its inverse to an arbitrary starting point of X.
Words close in normalized Hamming distance give close images, and each
listed action is approximated by a permutation of the words.

A function changing by at most one per letter has variance at most n under
the uniform distribution, by conditioning on a letter. The mean square
difference after a permutation is at most 4n. Apply this to truncated
Hamming distances to the inverse images of balls of a fixed finite net
in X. For large n there is a word for which all these differences are
small compared with n, simultaneously for the whole list of permutations.
A ball containing its image then gives an approximate fixed point.
Compactness supplies the common fixed point.

The Lean endpoint is `Urysohn.Sphere.fixedPoint`. The solution module
transports the action along the given group presentation. Both the proof
and the award check for the original question passed.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
