# A Boolean group and unique homogeneity

The conditional construction for TBE-OP-11259 and 11260 uses the sign
requests, least essential coordinate and seed colouring of Deklan
Webster’s biconnected group. The principle that suffices for the
category argument is cov(ℳ) = 𝔠, a consequence of CH. The construction and both applications are
formalised in `Spaces/BooleanLipham` and `OpenProblems/Resolved/BooleanLipham`. All smallness
bounds below mean strictly less than the continuum.

## The wall and the cut

Use a Polish, connected, locally connected Boolean group X. A continuous
real function f cuts it into two strict sides and a closed wall S avoiding
zero. At every wall point both signs occur arbitrarily close. In any open
neighbourhood, sufficiently near points of the same strict sign can be
joined within that sign and the given neighbourhood. No nonidentity
translate of S contains a relatively open part of S. In the measure
algebra take the sets of measure 1/3. Intersections and unions give the
local connections, and exchanging equal small parts proves the assertion
about translates.

As in Webster’s construction choose a countable dense sequence in a product
of continuum many copies of X. Each coordinate has a natural level and a
colouring of the sequence. At that coordinate the seed hits the wall densely
together with the other coordinates at equal or higher levels, all from
one colour. Arrange that only these designated generators in the seed
subgroup hit the wall. At a prescribed wall hit one can choose off the
nontrivial translates of S by the earlier finite subgroup. At all other
choices avoid even S. The seed subgroup is countable.

To meet a regular open cut missed by a small subgroup, project to its
countably many essential coordinates. Use a coordinate of least level as
the first factor, and write the product as X × Y. A dense set of y in Y
has the union of the two open sections dense in X. For such y take the
intersection of the closures of the two sections. The closure K of all
these intersections in the product is nonempty, since some pair of
opposite points agrees off this essential coordinate.

Every open piece of K projects somewhere densely onto Y. Indeed, take
a rectangle with connected first factor containing one of the indicated
intersections. Both sides hit that factor for nearby parameters. For
each nearby parameter with dense union, the closures therefore intersect
in the rectangle. This lets us avoid all the undesired walls on the
other coordinates.

No open piece of K can lie in an old translate of the first wall either.
Work near a point in one of the section intersections. Within a smaller
rectangle two witnesses in the open sides may be chosen off the wall.
They must have opposite signs. Otherwise the connecting set would meet
the section intersection off the wall. The two witnesses persist over
a neighbourhood of the parameter. Each strict sign nearby then belongs
to the corresponding section closure for every parameter with dense
union. Both signs accumulate at every nearby wall point. Thus K contains
a relatively open patch of the whole translated wall. The seed translated
by the old group element hits this patch, contradicting the missed cut.

Consequently all the bad sets are nowhere dense in K. One also avoids
specified single-coordinate values, using translated walls through them.
The hypothesis on category gives a point avoiding all the small families
of obstructions. Outside the essential coordinates one has freedom to
meet the sign requests for each new group element.

## Diagonalization using individual coordinates

The admissibility problem in the [earlier notebook](../lipham-spaces-study/obstructions/uniquely-homogeneous.md)
is avoided by testing one output coordinate at a time. A continuous
map to X from a dense subgroup is coded by the regular open hulls of
the preimages of countably many basic opens. Each is determined by at
most countably many coordinates. The values can be reconstructed on the
subgroup, and the rule may be totalized arbitrarily elsewhere provided
it still uses only those coordinates. There are at most continuum many
codes by separability.

For every code and output coordinate i, let g be the rule and J its
countable support enlarged to contain i. At its stage, with current
subgroup H, ask for a permissible input on J such that both g(x)
and g(x) + xᵢ are outside the projection of H at i. If possible, adjoin
that input, fulfilling all sign requests outside J. Permanently forbid
g(x) at i. It is absent from both H and the new coset by the two tests.
All later stages avoid the forbidden values.

Include zero among the bans from the outset. If x is outside an earlier
subgroup H, write it as the last added generator plus a member of the
group immediately preceding that generator. No coordinate of x can equal
the corresponding coordinate of any element of H. Such an equality would
produce a zero in this new coset on adding that element of H. In particular
each projection is injective outside the seed, and distinct stages add
distinct elements.

Now suppose that the rule is one coordinate of a continuous injection e
of the final group into itself. A successful ban contradicts membership
of e(x) in the group. Otherwise for each x outside H and its preimage
under e, the value e(x)ᵢ lies outside the old projection. Since x satisfies
the avoidance conditions at the tested stage, the displacement e(x)ᵢ + xᵢ
must lie in the old projection. Injectivity makes both exceptional sets
small. The entire displacement range is therefore small. As a continuous
image of a connected space in a metrizable group this range must be a
singleton. This holds at every coordinate, so e is translation by e(0).

The proof does not require any future element to honour the sign requests
of an earlier stage. It only has to satisfy the old restrictions on the
countably many coordinates that determine the tested output.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
