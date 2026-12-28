# Two added points in Vaughan’s construction

The [Vaughan notes](../highlights-study/parcels/vaughan.md) record a
two-point extension lemma and the embedding of the ordinary columns as
follow-ups. The space in the lemma has a countable base of compact open
sets and is Hausdorff. The prescribed closed sets H and K are disjoint.

## The extension

Each open set is a countable union of clopen sets. To separate H from K
by a clopen set U, enumerate a clopen cover made of sets missing H or
missing K and give each point the side of its first covering set. The
pieces are clopen and the union on either side is open.

Take the topological sum of the one-point extensions of U and its
complement. This gives a compact Hausdorff space with a countable base
of compact open sets. The old space embeds openly, leaving precisely
the two added points p and q. Adjoining p to H and q to K gives closed
sets. Either new point can be isolated, as happens for both if the
original space is compact.

## The density condition

If the old space is required to be dense, each complement of a
prescribed set must escape every compact subset of the old space.
Otherwise the union of one enlarged closed set and the image of a
compact subset would be closed, contain the whole old space and miss
the opposite point.

Conversely choose an increasing compact exhaustion whose interiors
cover the old space. Alternately pick a point outside K and one outside
H, at step n avoiding both the nth compact set and a compact set of
the exhaustion containing all previous choices. The even and odd
subsequences form disjoint closed sets, each escaping every compact set.
Add them respectively to H and K before separating. The two clopen
parts are now noncompact, so their one-point extensions both have
dense original subspaces.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
