# Graph recognition by a single homology group

## Informal proof before formalisation

Use either of the two compact tests of CurveRank.Test. For any linearly
ordered family of injective circle maps, mark on each image a point
missed by all later maps. Their degree-one classes are independent over
every commutative coefficient ring. Indeed a relation involves only a
finite subfamily. Enumerate it in order and use the existing marked
circle argument. In particular, two different images force rank at
least two over every nonzero commutative ring. Reverse the order if the
marks are missed by all earlier images.

Suppose the space is connected, locally path connected, nondegenerate
and has no cut point. If it is not a finite graph, no finite union of
simple paths can exhaust the space, by the separation and realisation
lemmas. Take a simple path joining distinct points. Whenever a
nondegenerate path connected finite union has been constructed, the
ear lemma extends it to another such union and supplies an injective
circle in the larger union with a marked point outside the smaller
one. Iterate this fixed choice. The earlier circles all lie in the
smaller union, so the sequence is independent simultaneously over
every coefficient ring. Thus a rank below aleph zero for just one
nonzero commutative ring forces a finite graph. This includes finite
generation without having to assume the module is free.

If rank is at most one, the finite graph is Hausdorff and contains a
circle by the absence of cut points. Failure of surjectivity produces
an extra circle with a different image, which contradicts the
two-circle bound. This gives a circle criterion without a hypothesis
on the fundamental group or any other homology group.

## A homological proof, before formalisation

In either compact test of CurveRank, two continuous injections of the
circle with equal fundamental classes in H₁ over a nonzero commutative
ring must have the same image. An unshared point would mark the first
in a list of two circles, and their independence from GraphHomology
would contradict equality. In particular freely homotopic circles have
equal images by naturality and homotopy invariance. This forces every
self-map homotopic to the identity and injective on the given circle
to preserve its image.

For a topological group under either test take an injective circle e
and the translates x e(1)⁻¹ e. Translates associated with path-joined
points are homotopic by translating along the path. Thus the circle
through x contains each point path-joined to x, and equals the path
component. A nontrivial loop supplies such a circle by the compact
test theorem. This also proves the conclusion in weak Hausdorff groups
of dimension at most one without a dispersion hypothesis.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
