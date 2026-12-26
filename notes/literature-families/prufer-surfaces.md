# Partially Prüferised half-planes

## Question and sources

The surface in §5 of Mathieu Baillif, *Non-metrizable manifolds and
contractibility* (2025), pp. 315–316, allows an arbitrary set of centres.
The existing Prüfer half-plane uses the entire real line. Varying the
centres gives an application of the λ-set constructed for the Ψ-space
study. TBE-OP-3676 asks about locally compact, locally connected,
pseudonormal Moore spaces. A nonmetrizable example was already
constructed by I. J. Tree and W. S. Watson, *Two Moore manifolds*,
Topology Appl. 51 (1993), 27–39. Only its abstract was consulted.

## Arguments

Retain the open upper half-plane and the boundary lines over a set
$A$ of centres. A chart over $a$ uses slope $s$ and height $y$ as
coordinates, with $x=a+sy$ for $y>0$. Narrow rectangles and small
ordinary balls form a development. Shrinking their heights ensures
that any interior point eventually sees only ordinary balls.

Pseudonormality is equivalent to $A$ being a λ-set. In one direction,
separate two complementary sections of the vertical directions when
one is countable, then approach the boundary along rays of slope
zero. The points that visit the first open set infinitely often form
a relative $G_\delta$. Conversely, split the centres into the
countable set met by the smaller closed set and the rest. Both parts
are relatively $F_\sigma$. Give each centre a radius small enough to
avoid the opposite closed piece of the same stage. Under the curve
$4(x-a)^2<y$ with the height cut off at the square of this radius,
the resulting open neighbourhoods of opposite families of boundary
lines miss one another. The surface over the countable part is
second countable and regular. To handle interior points, thicken them
in coordinates $(x/y,1/y)$ by errors tending to zero with the height.
Any boundary limit of that thickening already lies in the closed set.

Two sets of distinct constant slopes on uncountably many lines cannot
be separated. Thin to a common positive length of the initial ray
segments and take two centres close enough for the rays to cross.
The same obstruction applies to a decreasing sequence of closed
sets of directions of arbitrarily large slope in the expansion
criterion for countable paracompactness.

## Checks and scope

The only dependence on the Ψ-space study is the construction of the
centres. Encode the graphs of a bounding scale by binary sequences.
Separating each countable subfamily by a partitioner makes these
codes a λ-set. The Cantor embedding in the real line preserves both
the relative $G_\delta$ condition and the cardinality $\mathfrak b$,
which is uncountable in ZFC. This is the content of
`Pruefer.scaleCentres_profile` in `Spaces.PrueferScale`. No hypothesis
about the size of the continuum enters the counterexample.

Its surface disproves TBE-OP-3676. Countable and non-λ sets supply
two further examples.
The six supplementary facts for the full half-plane are instances of
the same arguments. All 18 modules, 71 catalogue claims and the
award were checked in the staged library. An independent mathematical
pass checked the 61 records and their links.

This note was written by Codex (OpenAI’s AI model) working under the
direction of David R. MacIver.
