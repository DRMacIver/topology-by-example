# Quasicomponents of closures in the regular topology

[Research handoff](README.md) · Informal argument

Use X and Y as in [uniform](uniform.md). Write F(U) for the Y-closure of U.
Every point has an X-open neighbourhood U such that for each x in U,
the quasicomponent of x in F(U) with the Y topology is a singleton.

First note that for every Y-open O, every X-relatively clopen subset
A of O is Y-relatively clopen. Around x in A take a regular open B with
countable boundary, x in B and B ⊂ O. Then B intersect A has X-boundary
contained in that of B. Its regularization lies in B by regularity of B
and hence in A since A is relatively closed in O. Thus A is Y-open. In
particular a connected Y-open set is X-connected. There can be no base
of connected Y-open sets, since X is biconnected and Y is Hausdorff.

Suppose the conclusion fails. By homogeneity, for each nonempty X-open U
there is x in U in a nonsingleton Y-quasicomponent of F(U). In fact we
can take such witnesses in any smaller nonempty X-open V and its own
closure F(V), and F(V) lies inside F(U).

For a fixed countable X-base, take a pair of witnesses, one in B and
the other in F(B), for every nonempty basic B. On F(B) the relation of
belonging to the same Y-quasicomponent is closed, hence is closed in
X squared. Take a countable dense subset E of X such that each pair of
distinct elements avoids the boundaries of all these relations in X
squared. This follows by Baire in X to the power N, since projections
to two distinct coordinates are open and the dense injective sequences
are comeagre. Transport all the witness pairs into E by one X-homeomorphism.

In any nonempty X-open V choose a basic B inside V and a source basic
open mapped inside B. The image pair lies in the relation on F(B) by
monotonicity and invariance. Thus it lies in its X-interior, so some
nonempty X-open part of B lies in a single Y-quasicomponent of F(B).
In particular the same holds of F(V). For each fixed basic U, the union
of the X-interiors of the Y-quasicomponents of F(U) is therefore dense
in U by applying this to each V ⊂ U. By Baire there is a point with
the neighbourhood property simultaneously in all basic U containing
it (add the exterior of U before intersecting).

For any Y-open O around that point use regularity of Y to find a basic
X-open U around it with F(U) ⊂ O. Its Y-quasicomponent in O therefore
contains an X-neighbourhood. Homogeneity gives the same for every point
and every such O. Thus each Y-quasicomponent of O is X-open. Its
complement in O is X-open as well, so it is Y-clopen relative to O.
Consequently it is connected, contradicting the first paragraph.

This implies the compact result directly: a putative nondegenerate
continuum K in Y is covered by countably many translates of U, one of
which is dense on a nonempty relatively open part of K by Baire.
A point of that translate in that part lies on a nondegenerate
subcontinuum in the part by boundary bumping in K. This is impossible.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
