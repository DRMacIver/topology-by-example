# Two general constructions in the initial plan

[The initial questions](../research.md) are settled by specific
examples, including Deklan Webster's
[ultrafilter construction](../../../lean/TopologyByExample/OpenProblems/Resolved/FilterBelow.lean)
and [two open points](../../../lean/TopologyByExample/OpenProblems/Resolved/TwoGenericPoints.lean).
Check the generality of the original arguments separately, without
changing these solutions or their credit.

## Replacing an ultrafilter limit

Take a free ultrafilter on the discrete natural numbers. Replace its
limit by any space $X$. Require the trace of an open set on $X$ to
be open and, if nonempty, require the trace on the integers to belong
to the ultrafilter. Every neighbourhood of any point of $X$ then
has large trace. An open set either has small trace and is closed
in the discrete part and the whole space, or has large trace and
its closure adds the whole of $X$. Both closures are open.
If $X$ is Hausdorff this is sober. A closed irreducible subset meeting
an isolated point is that singleton, and the remaining case reduces
to $X$. For nontrivial Hausdorff $X$ no retraction onto $X$ is possible
since neighbourhoods of any two of its points meet.

No sequence of integers converges to an added point. A constant
subsequence is excluded by freeness, and an injective subsequence
could be split into two disjoint infinite parts, at least one small.
Thus this topology and the sum topology have the same convergent
sequences with limits. Apply sequential equivalence, then the sum
calculation for homology and basepoint restriction for homotopy
groups. The conclusion in positive degrees requires no path
connectedness of $X$.

## Adjoining two isolated points

Give $X\sqcup\{a,b\}$ the topology in which $a,b$ are isolated and
every open set meeting $X$ contains both and has open trace in $X$.
The pair is dense, and the P-space axiom passes by taking countable
intersections. If $X$ is totally separated and $p$ is nonisolated,
each open neighbourhood of $p$ contains another old point $q$.
Separate $p,q$ by a clopen partition. Send the two classes to $p,q$
and fix the isolated points. This retracts the whole extension
onto a finite pseudocircle in the neighbourhood, with continuity
following from openness of both classes and the rule on the two
added points. Restriction gives the same retract inside each such
neighbourhood. Thus there is no contractible neighbourhood basis at
$p$ and even the inclusion of such a neighbourhood cannot be nullhomotopic.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
