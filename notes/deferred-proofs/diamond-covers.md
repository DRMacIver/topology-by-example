# Diamond and small density

Use functional diamond for every stationary subset of the first uncountable ordinal.
It gives CH by guessing characteristic functions on a bounded copy of the integers.

Countable tightness shortens the proof of meta-Lindelöfness in the original
notes. For a dense sequence d of length ω₁, every x is in the closure of an
initial segment. Fix one initial segment. Only countably many members of a
discrete family of closed sets can meet its closure. Otherwise index ω₁ such
members in any order. Every later stage of d would meet a later member, against
the existing stationary obstruction. So nonempty discrete closed families have
size at most ℵ₁, by indexing according to the first initial segment witnessing a
meeting. The same initial segment argument lifts point-countability from the
dense points to X, since every neighbourhood of x contains some point of the
countable segment for x. The expansion and finite-order induction in the
π-character proof now apply with no assumption on 2^ℵ₁.

For the Lindelöf assertion, take a point-countable cover V by open sets with
compact closure. It has at most ℵ₁ nonempty members, by incidence with the dense
set. Index it by ω₁, padding with empty sets. If the stages at which the union of
the preceding opens is not closed are stationary, take a point in the boundary
outside that union at each of these stages. Close a club under the countably
many indices containing each such point to ensure that each open meets at most
one chosen point on that club. This makes the family of closures of the points
discrete even in the absence of separation.

Each colouring f of these points in ℕ admits locally finite open colour
neighbourhoods. Give Vᵦ a natural number h(β) larger than all colours meeting
its compact closure. Then the open neighbourhood of the point xα of colour
f(α) misses all Vᵦ with h(β) ≤ f(α). In the other direction the complements
of unions at levels ≤ n are decreasing closed sets with empty intersection.
Expand them to open sets Gₙ with closures of empty intersection. Cover each
compact closure by Gₙ and finitely many level-≤n opens. Close a club under
these indices for all n. At each stage α on it any point of the closure of the
preceding union belongs to the closure of the level-≤n part of that union,
for some n such that the point is outside the closure of Gₙ. Apply diamond to
the stationary family to guess the h functions. Colour each point by the least
working n for its guess (default zero). When the guess is correct the two
conclusions contradict each other.

The clopen initial unions on a club cover the space. Partition it by the first
club stage covering each point. These sets are clopen since the union at prior
club stages is either empty or the open union up to their supremum, itself a
club member. Each piece is closed in a countable union of compact sets, hence
σ-compact. There must be uncountably many nonempty pieces unless the whole
space is σ-compact. A map onto an infinite discrete space is incompatible
both with pseudocompactness and with finiteness of the clopen algebra.

## The submetacompact case
Diamond for stationary systems implies GCH at κ by guessing each subset of
a fixed bounded copy of κ inside κ⁺, with the universal stationary system.
The regularity of κ⁺ gives boundedness. A single stage above the copy can
guess at most one such subset.

Hence each discrete closed family of nonempty sets has size at most ω₁
by the diagonal bound for expansions. For a submetacompact space
this implies there is a cover by at most ω₁ opens with compact closure:
refine by order, successively covering the points of order k left after
the previous open sets. The remaining order-k intersections form a
discrete closed family and we choose one open per nonempty intersection.
Use all countably many orders and all levels of the θ-refinement.
For this small cover we can thin a stationary family of bad boundary
points by a θ-refinement of the cover. Some fixed level has finite order
at stationarily many of those points. Group its sets according to their
containing original opens. At each of the selected points record the
finitely many original indices used. Close a club under these finite sets.
At each point of the whole space any one group containing it is open and
meets at most one selected point on the club. Hence we have the same
discrete family as before. Steps 2–4 apply unchanged, giving a partition
into clopen σ-compact spaces. Such a space is meta-Lindelöf by taking
a countable subcover on each piece. This is stronger than just obtaining
Lindelöfness with finitely many clopens or pseudocompactness.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
