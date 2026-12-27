# Uniform path connectedness and g-contractibility

Problem 2464 asks whether there must be a continuous surjection of the
space onto itself homotopic to a constant. The negative answer is
reported in I. Krzemińska and J. R. Prajs, *A non-g-contractible
uniformly path connected continuum*, Topology and its Applications
91 (1999), 151–158, DOI 10.1016/S0166-8641(97)00194-6. I checked the
bibliographic record. The full article was unavailable. The independent
[construction](../../lean/TopologyByExample/Spaces/UniformPaths) below
is sufficient for the stated problem.

## A spiral and a compact family of paths

Write hᵢ = 1/(i+1) and h∞ = 0. Put a vertex of height hᵢ at phase zero
on the circle of phases. From vertex i to vertex i+1 take one turn of
a spiral, with height 1/(i+1+t) at phase t, and countably many parallel
turns converging to it. At infinity these become a circle. Connect each
vertex to a common root by a spoke. Mark the spoke by a label in the
unit interval, and include all limit spokes. Choose the labels so that
each member of a countable dense set occurs on arbitrarily long blocks
arbitrarily far out. The turns are distinguished away from phase zero
by two further real coordinates. The spokes are distinguished in their
interiors by their starting heights and labels.

The turns and spokes are compact continuous families. Paths from any
fixed start to any fixed end can travel to the root, visit a whole
chosen turn via its two spokes, and return through the root. Allow
excursions along the limit spokes as well. Compactness and uniform
continuity give one subdivision bound for all the paths at a given
tolerance. This is the uniform covering condition asked for in the
problem.

## The obstruction

On the part of phase different from zero, dividing the turn markers by
distance from zero gives a continuous map into a countable subset of
the plane. A compact locally connected parameter space therefore hits
only finitely many marker pairs at phase one half. Take preimages under
a surjection of the midpoints of the parallel turns at a fixed vertex,
and pass to a convergent subsequence of parameters. A fixed turn or
spoke cannot have supplied these infinitely many labels. The limiting
preimage belongs to the spiral, the limit spokes or the limit circle.
The last two families have compact locally connected parameter spaces.
Consequently all but finitely many spiral midpoints must occur in the
image of the spiral itself.

A null homotopy would give a bounded continuous real lift of the phase
of the surjection. On the positive-height part there is another lift,
equal to i+t on the ith turn and i on the open ith spoke. Their difference
is integer-valued where both are defined. Starting at a spiral midpoint
in the image, hold this difference fixed up to the middle of the spokes.
If no such midpoint of a spoke were reached, that part of the spiral
would be clopen, by the explicit lift equation. It could not contain
all the spiral midpoints since the first lift is bounded. Thus the
image hits a spoke midpoint within a bounded number of indices of each
sufficiently late turn. All the dense labels must occur.

Finally cover the preimage of the middle of the spokes in the compact
turn parameter space by finitely many rectangles mapping into the middle
third. At fixed turn index a connected time interval in such a rectangle
cannot switch from one finite spoke to another. Sampling one time in
each rectangle places all labels encountered in a compact countable
subset of the unit interval. Such a set cannot contain the dense labels.

The recorded award for 2464 is for a separate construction, the spoked
circle. The argument here is a second proof.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
