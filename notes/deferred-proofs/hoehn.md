# Mohler's question on chainability

TBE-OP-0342 is Lewis, Question 7 in Chapter 34 of *Open Problems in
Topology II*. L. C. Hoehn, [*A non-chainable plane continuum with span
zero*](https://doi.org/10.4064/fm211-2-3), Fund. Math. 211 (2011),
149–174, p. 150, gives the negative answer. We need four properties
of the continuum. Here is how to get them from a five-arm variant of
the turning words in that paper. The statements about the plane and
span zero play no role.

For each bonding map use a path on each arm that covers the entire
star. As the parameter moves from the tip towards the hub, use guards
at the two ends and three other arm colours in the interior. Successive
colours are joined via the hub. Between marked checkpoints let the
word run out cyclically and reverse, with the depth of each turn
depending on both its block and its arm. Change one radial height
gradually in steps of size at most the reciprocal of twice a power of
two. The outer halves of all the arms map isometrically to the same
outer half.

* The inverse limit is tree-like by the finite star projections. A
  proper subcontinuum eventually misses the hub in every projection.
  Otherwise cofinally late projections contain the hub and a tip,
  since images of later hubs are tips. They therefore contain an
  entire arm, mapping onto the preceding star. This contradicts
  properness. Every sufficiently late projection of a proper
  subcontinuum thus lies in just one arm. The resulting interval
  projections rule out triods there. The full limit cannot be covered
  by two proper subcontinua, which excludes the remaining case.
* A fine chain cover gives integer ranks to the visits at the hub and
  outer marks. Adjacent ranks differ by one and equal ranks must agree
  in colour. Two expanded walks starting at equal rank in the same
  direction must have the same input arm. If all checkpoint ranks
  agree, three separated heights would have to fit into just two
  ranks. When a walk passes a checkpoint rank, agreement of the two
  walks forces equal turning depths, which identify the input arm.
  Compress ranks to the ones occupied before expansion. The guards
  and the preceding rigidity recover adjacency and colour separation
  there. Descending to the first star would give its five neighbours
  different colours on two ranks. This yields a uniform obstruction
  to small fibres of interval maps.
* To prove weak chainability, synchronize the visits on different
  arms, allowing backtracking. The difference between their images
  is confined to a common outer half, with a summable error preserved
  by all previous maps. Reparametrizations fit successive paths by a
  crossing argument in the square. In the inverse limit of intervals
  these errors telescope to zero. The resulting closed relation between
  the two limits is total and onto by compactness and single-valued by
  the error bound. It gives a continuous surjection from a chainable
  continuum.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
