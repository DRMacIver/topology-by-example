# Enlarging a cell-like map in the presence of double points

Suppose f from X onto Y is a cell-like map of compact metric
spaces with Y infinite-dimensional. Suppose p from X into a
compact metric space Z is continuous, at most two-to-one and f
is injective on the union of the two-point fibres of p.
Then Z admits a cell-like map onto an infinite-dimensional
compact metric space.

## Contraction at a prescribed point

For a compactum which contracts in every neighbourhood of a
Hilbert cube embedding, any continuous map from it to the cube
contracts in every neighbourhood of its image. Extend this map
across the cube coordinate by coordinate, then contract the
embedded compactum in the inverse image of the neighbourhood.

To arrange for such a contraction H to fix the value at o, choose
a continuous function a with a(o) = 0, equal to 1 off a small
neighbourhood of o. Follow H(x,t) up to time a(x), interpolate
linearly to H(o,a(x)), and return along H(o,t) to time zero.
Near o the tube lemma applied along the path of o keeps the
interpolation in the specified open set. Elsewhere the endpoints
coincide at time one. This lets us paste contractions of two
cell-like compacta meeting at just o.

## The quotient

Identify two values of f when some representatives have the
same p-image. Two such identifications sharing an endpoint
must use the same point of X there, so the relation is transitive.
It is closed by compactness and the classes have at most two
elements. On Z identify points in p(X) when their representatives
have related f-values, leaving everything else a singleton.
This too is a closed equivalence relation. Its quotient W is
compact metrizable and the induced map Y → W has finite fibres.
The dimension bound for light maps forces W to be infinite-dimensional.

Each f-fibre embeds under p. When two fibres are identified,
their images share exactly one point. Thus each class in Z is
a singleton, a cell-like compactum, or a union to which the
pointed contraction applies.

Taking Z to be the four-cube would suffice for TBE-OP-0247.
The missing ingredient is a map p satisfying the stated hypotheses.
The [embedding argument in dimension five](cell-like-cubes.md)
does not supply it. The problem remains open here.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
