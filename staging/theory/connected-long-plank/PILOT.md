# Connected long-plank corkscrew pilot

The proposed level space is the product of the closed long ray and the closed
real unit interval with its upper-right corner deleted. Its top and right edges
are disjoint closed sets. The existing double Jones construction identifies the
top edge across even-to-odd levels and the right edge across odd-to-even levels,
and adds its two ideal ends.

Willard, *General Topology*, Exercise 18G(1)–(3) supplies the corresponding ordinal
plank construction and its regularity and failure of functional Hausdorffness.
The actual passage has been checked. It does not state that the present
long-ray/real-interval variant is connected or locally connected. Those are new
proof obligations in this parcel, rather than claims attributed to that source.

The checked transfer uses a continuous map from the ordinal corkscrew to
the new corkscrew which fixes the two ideal ends. On each level, its first
coordinate maps an ordinal to the minimum of its long-ray block and sends
infinity to infinity; its second coordinate sends the natural number `n` to
`1 - 1/(n+1)` and infinity to one. Exact preservation of both gluing loci makes
the map descend. The already proved equality of continuous metric-valued
functions at the old ends then gives the same equality at the new ends.

Connectedness and local connectedness are proved directly for double
Jones spaces with connected, locally connected levels and nonempty gluing
loci. Adjacent levels meet; the two full tails, with their ideal endpoints, are
connected. Connected components of an open set are open on each level and
contain a full tail whenever they contain an ideal endpoint.

The two new modules have passed targeted builds without warnings, endpoint
environment lint, and a standard-axiom client. Their generic continuous-map
interface has also been instantiated at independent source and target universes.
The actual seed is regular, Hausdorff, connected and locally connected, but is
not functionally Hausdorff and is not completely regular.

The seed's complete 28-property profile and the eight proposed downstream
clients remain unproved. In particular, the path barrier and the countable
metacompactness decomposition must still be checked on this actual carrier.
No new resolved study pattern is claimed. Publication paths and the generic
double Jones links need adjustment on promotion; all files remain staged.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
