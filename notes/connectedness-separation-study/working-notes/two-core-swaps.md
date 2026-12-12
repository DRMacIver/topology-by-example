# Any fixed finite number of disjoint cores

This informal extension of the [two-core equivalence](two-core-equivalence.md)
uses the same thin strip input. It has not been formalized in Lean.

For every positive integer $m$, existence of a nontrivial Polish
biconnected space without a dispersion point is equivalent to
existence of such a space with $m$ pairwise disjoint closed discrete
dispersion sets. Call a space with the first list of properties a
candidate.

In fact suppose a candidate $Y$ has a countable set $T$ meeting
the intersection of every pair of nondegenerate connected subsets.
Then there is a candidate with **countably infinitely many** disjoint
dispersion sets whose union is closed discrete. We prove this
assertion first.

## Adjacent swaps

Make $T$ closed discrete by the [graph theorem](two-core-countable-graph.md)
and take the open presentation $p:R\to Y$ from the
[equivalence proof](two-core-equivalence.md#an-open-presentation-of-the-carrier).
The graph preserves the marked intersection property by projection.
Use configurations $(r_i)_{i\ge0}$ of points of $R$ over one
$y\in Y$, now indexed by the natural numbers starting at zero.
As before this space $V$ is homeomorphic to Baire space and
$q:V\to Y$ is open. Let $s_n$ exchange positions $n$ and $n+1$.

Use countably many matching types, the identity and all $s_n$.
For each type choose a dense countable set of configurations,
invariant under its matching rule. To do this, schedule the
countably many pairs of a type and a nonempty basic cylinder.
Choose a fresh point downstairs outside $T$ in the open image of
the cylinder and choose a nonconstant configuration there in the
cylinder. Add its orbit under that one rule to the selected type.
These orbits have size one or two. Only one type occurs over
any selected $y$. The orbit of each selected configuration under
**all** adjacent swaps is infinite, since finitely supported
permutations can move a letter to infinitely many positions
occupied by a different letter, or move infinitely many distinct
letters to position zero. Add the unique configurations over $T$
as marked labels separately.

Glue two seeds at the ports with the prescribed matching as in
the equivalence proof. Denote the resulting Polish space by $Z$.
All matched ports together are closed discrete. The map to $Y$
has totally disconnected fibres since over each point at most
one matching rule is used, and its fibres over $T$ are singletons.
Thus any two nondegenerate connected subsets meet.

To check connectedness after finite deletions, use exactly the
two colour closures of the [finite-deletion argument](two-core-equivalence.md#two-copies-of-the-strip),
on the configurations remaining after omitting the deleted marked
fibres. The surviving dense identity type identifies the two
ordered pairs of closed sets. Each surviving dense swap type makes
this pair invariant under its swap. The common boundary is contained
in finitely many deleted nonconstant configurations. It must be
empty since their full orbits are infinite. The resulting continuous
binary function is constant on each configuration fibre. Indeed
any two cylinder prescriptions on the same fibre can be made
compatible by a finitely supported permutation moving one finite
set of positions off the other. Every such permutation is a product
of adjacent swaps, by sorting on a sufficiently long finite prefix.
As before openness and finite removal downstairs give constancy
on the whole remaining space. This proves that $Z$ is a candidate.

## Why each swap type disperses

Delete just the matched ports of type $s_n$. On both seeds use the
reflection into $V$, then retain the first $n+1$ letters **without
their order**, keeping multiplicities. All surviving identifications
preserve this finite multiset. The resulting map is continuous
by closed pasting into the quotient of $R^{n+1}$ by coordinate
permutations. This quotient is totally separated. Two distinct
finite orbits can be distinguished by a clopen set in the product
containing one orbit and missing the other, then taking its union
over the finite permutation group.

A connected subset therefore has constant multiset. As the prefix
is nonempty, it determines the point of $Y$ under $p$, common to
all letters. The subset lies in a totally disconnected fibre over
$Y$, hence is a singleton if nonempty. This proves the assertion
for each $n$. The marked set itself also disperses $Z$, by total
disconnectedness of $Y\setminus T$ and of the fibres.

## The finite conclusion

Given any candidate and a fixed $m$, if some Polish subcandidate
has $m$ disjoint countable dispersion sets, make their union closed
discrete by the graph theorem. Otherwise the
[finite packing argument](two-core-finite-packing.md) supplies a
subcandidate and a countable set on which all nondegenerate
connected subsets have traces belonging to a single ultrafilter.
Two such traces intersect, so the swap construction applies.
The reverse implication is immediate.

This does not show that unbounded finite packings on varying
subcandidates can always be assembled into an infinite packing
on one space. In particular the equivalence for each finite $m$
does not assume such an assembly.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
