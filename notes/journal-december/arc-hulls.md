# Arc-connected hulls and exact cardinalities

## Informal argument before formalisation

In any arc-connected space X, an arbitrary subset A of size at most κ
lies in an arc-connected subset of size at most κ whenever κ is at
least the continuum. Choose once an embedded path for every ordered
pair of different points, and a constant path for each equal pair.
From a set S pass to the union of the images of the paths for pairs
in S. This contains S. The union has cardinality at most κ, since
there are at most κ pairs and each path has at most continuum many
points. Starting with A, take the union of these iterates at all
finite stages. Any two points occur together by some stage, so the
next contains an arc between them. Restricting the codomain to the
union preserves the embedding.

Apply this in Evgenii Pavlov's branch endpoint example. Choose κ of
the closed discrete endpoints for any κ between the continuum and
two to the continuum. These remain closed discrete in their hull.
The countable dispersion set restricts by intersection, so we have
an example of exactly κ points of extent κ. Conversely one arc gives
the continuum lower bound in every nondegenerate example, and Pavlov's
trace theorem gives the upper bound.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
