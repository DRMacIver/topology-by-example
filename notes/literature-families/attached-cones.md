# Cut points above a Lindelöf non-D space

[The family](../../content/families/attached-cones/index.md) attaches
a line at every point of a uniform-height cone. The cone makes the
space connected even when the original space is totally disconnected.
Both steps leave the original space closed in the result.

## D-spaces

Gruenhage, [*A survey of D-spaces*](https://webhome.auburn.edu/~gruengf/papers/dsurv5.pdf),
§6 and Theorem 7.1, records the results of Borges and Wehrly on compact
factors, closed images and perfect preimages. For the inverse image
proof the only separation condition needed here is T₁ on each compact
fibre. Cover that fibre by finitely many of its assigned sets. The map
is closed, so the same sets cover nearby fibres. The resulting assignment
on the image has a closed discrete kernel. Lift each of its points to
the finite selection on that fibre. The lift is closed discrete since
away from the kernel one can avoid the chosen fibres, and near a point
of the kernel one need only consider a finite subset of a single fibre.

For the cone, first cover a strip with the assigned set at the apex.
The rest is a product with a compact interval. For the attachment,
first select a kernel on the zero section. On each line cover the
remaining closed part using a second countable space. The additional
points lie off the zero section and every subcollection has closed
trace on every line. Both steps therefore preserve the D-space property.
Closed heredity gives reflection.

## Covering properties and examples

For paracompactness, extend a locally finite refinement on the zero
section by intersecting the inverse images of its members with the
corresponding cover members. On each line leave a smaller interval
around zero untouched and use a locally finite refinement on the rest.
These choices are locally finite even on the zero section because
line lengths can be chosen independently. Conversely the zero section
is closed. The cone also preserves and reflects paracompactness.

Starting with ranked supports gives a paracompact Hausdorff cut-point
space that fails to be a D-space. This is another witness to
TBE-OP-11467, since paracompactness implies meta-Lindelöfness. The
[earlier solution](https://github.com/DRMacIver/topology-by-example/pull/1837)
uses oscillating supports. The countable ordinals
give a nonparacompact example. A discrete countable space and Cantor
space give D-spaces distinguished by local connectedness.

The ranked supports have cardinality continuum. They form a subspace
of a Σ-product of two-element groups, so are Fréchet–Urysohn and
satisfy the first α-property. The attachment over their cone is
sequential but fails to be Fréchet–Urysohn. The site also gives
the cardinality, density and number of homeomorphisms for all
nonempty bases. The profiles remain partial, particularly for
dimension and stronger separation conditions.

This note was written by Codex (OpenAI’s AI model) working under the
direction of David R. MacIver.
