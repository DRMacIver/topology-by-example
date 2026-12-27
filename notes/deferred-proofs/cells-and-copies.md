# Cells in hyperspaces and disjoint copies in the plane

## From a cell to disjoint continua (2047)

The abstract of [Illanes and Martínez-de-la-Vega](https://doi.org/10.4064/cm7223-9-2017)
announces an equivalence for n ≤ m with n positive sizes. We prove the
implication in the catalogue for all positive m and n, allowing at most n
pieces and nonnegative sizes. The full proof in Illanes, *Cells and cubes
in hyperspaces*, Fund. Math. 130 (1988), 57–65, provides the background
for extracting arms from variation of continua.

Choose a member of the cell admitting the largest number k of nonempty
disjoint compact pieces in a partition. Each of the at most n connected
sets covering that member lies in a piece, so k ≤ n. Take disjoint closed
neighbourhoods of the pieces. On a smaller parameter cube the members
lie inside their interiors and hit each one. Intersections with these
neighbourhoods are connected by maximality. They give k continuous
families which distinguish parameters jointly.

Call a compact parameter set thin in dimension d if every d pairs of
disjoint closed sets in the cube have open enlargements disjoint within
each pair and together covering the parameter set. Opposite faces show
the full cube is not thin in dimension m. Thinness is preserved by finite
unions by shrinking and enlarging successively. A minimal compact
obstruction to an enlargement exists by compactness and is connected,
since solutions on two disjoint closed pieces can be glued. In a set
which is not thin in dimension d+1, some two points have the property
that every pair of disjoint open neighbourhoods leaves a remainder
which is not thin in dimension d. Otherwise two finite subcover arguments
give neighbourhoods of any two disjoint compact sets with thin remainder,
and the other d pairs finish the cover.

One of the k families distinguishes those two points. A lower Vietoris
test separates them, leaving a compact connected obstruction in its
relative frontier. Replace the ambient set for that family by the union
of its members on this obstruction. Each member can be extended a little
outside the union, by the nearby parameters satisfying the test. For
the first step use unions over compact connected neighbourhoods in the
cube. For each later step, nearby members in the new family must meet
the given member, or one could successively choose m extensions disjoint
off the union and already have an m-od. Thus small connected extensions
joining nearby members remain available.

Induct on the reduced dimension. To add back one arm, extend the
distinguished member beyond the restricted union, avoiding one point
outside the core on each old arm. Boundary bumping allows a connected
extension meeting the old continuum in a connected set. Indeed m compact
pieces partitioning their intersection would already yield m separate
arms by bumping out of disjoint neighbourhoods. Otherwise take a maximal
such partition and use the piece containing the distinguished member.
Enlarge the core by the connected intersection and add the extension.
The selected points preserve all old arms. This gives sizes summing to m.

## The Cantor family of plane copies (3367)

The source for the geometric construction is L. C. Hoehn, *Non-chainable
Continua and Lelek's Problem*, Toronto dissertation (2011), Chapter 3,
Proposition 5 and Chapter 4, Example 2. The article
[Proc. Amer. Math. Soc. 141 (2013), 2543–2556](https://doi.org/10.1090/S0002-9939-2013-11760-0)
was available in abstract.

The five-arm turning construction has two matching terminal stems.
This lets two drawings run through a thin spiral strip at interleaved
turning depths, with both terminal arms outside. The radius separates
successive turns by a small positive offset. Angular motion is concentrated
near the half-integer turns. The resulting two drawings are disjoint,
injective on neighbourhoods of the standard fan and arbitrarily close
on the fan to a common folding map. The large-fibre argument from the
five-arm construction persists for the selected sequence of folds.

At stage k keep charts indexed by binary words of length k with disjoint
compact fan images. The same next fold works for all of these finitely
many charts. Choose the uniform errors to decrease at least geometrically
and small enough that two limiting points which coincide must have the
same prefix at level k and projections within 1/(k+1) at every earlier
level. This is possible by compact separation and uniform continuity of
the inverse charts and the finitely many earlier compositions. Evaluating
at the k-th coordinate of a thread gives uniformly convergent drawings
on the product of Cantor space and the inverse limit. Equality of limit
values forces all bits and coordinates equal. Compactness gives the
product embedding, and the individual copies follow by restriction.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
