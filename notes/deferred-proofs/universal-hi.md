# Cook's universal hereditarily indecomposable continuum

TBE-OP-2086 asks for a hereditarily indecomposable metric continuum into
which every such continuum embeds. The abstract of T. Maćkowiak,
[A universal hereditarily indecomposable continuum](https://doi.org/10.1090/S0002-9939-1985-0781076-0),
Proc. Amer. Math. Soc. 94 (1985), 167–172, confirms the affirmative answer
and Cook's question. The article itself was unavailable. Here is the
argument used in `Spaces.UniversalHI`.

## A fold

Let Y be a compact Hausdorff continuum, f a continuous real function on Y.
Use three closed sheets in Y × [0,1].

* The left sheet has height zero over f ≤ 3.
* The right sheet has height one over f ≥ −3.
* The middle one over −3 ≤ f ≤ 3 has height (2−f)/4 clipped to [0,1].

Some component D of the union maps onto Y. If there is no point with
f < −3, take the component containing the right sheet. Otherwise use the
component of a point over f < −3. For any clopen two-colouring, colour Y
by the sole lift's colour off the strip. On the strip take the right colour
when the left and middle agree, the left colour otherwise. This is continuous
because sheets coincide near the boundaries. The resulting colour on Y
is constant. If a fibre missed D, compactness and equality of components
and quasicomponents would give a clopen colouring separating the whole fibre
from the chosen point.

Any map p from a hereditarily indecomposable compact Hausdorff continuum X
to Y lifts through D. If its image lies inside the strip, lift on any sheet
meeting D over the image. Connectedness keeps the entire lift in D.
Otherwise put g = f ∘ p. In {g ≤ 2} take the union of components meeting
{g ≤ −3} and in {g ≥ −2} the union of those meeting {g ≥ 3}. The unions
are compact and disjoint. An intersecting pair of such components could
not be nested. Enlarge these unions to disjoint relatively clopen sets
inside the two domains using the compact spaces of components. Use the
left and right sheets on them and the middle sheet elsewhere. The seams
are at g = 2 and g = −2 where the lifts agree. The image meets D at a
unique lift outside the strip.

## The inverse limit

Start with the Hilbert cube and repeatedly apply the fold. Identify the
product of the cube and an interval with the cube by prepending height.
The bonding map drops this coordinate. Countably many continuous real
functions on the cube suffice to test all pairs A, B of incomparable
compact subsets. Some test takes a value below −3 on A and one above 3
on B while staying below 2 on A and above −2 on B. Choose it using
disjoint small neighbourhoods of points witnessing both differences.
Schedule every test on every stage at a later fold by pulling it back
along the intervening projections.

If intersecting subcontinua of the limit were incomparable, compactness
would preserve witnesses to both differences at some common stage.
Their projections at the fold for the corresponding test must lie in
different sheets. Over f < 2 the left sheet is relatively clopen and
over f > −2 the right sheet is relatively clopen. This contradicts
intersection. Finally lift an embedding of any hereditarily indecomposable
metric continuum into the initial cube along every projection. The map
to the limit is injective at the first coordinate and hence an embedding.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
