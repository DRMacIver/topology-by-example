# Removing dispersion points from all connected subsets in the grid case

This informal argument uses the [dense subspace test](two-core-dense-point.md).
It has not been formalized in Lean.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point, with disjoint closed countable dispersion sets $A,B$. Call
a point a centre if it is a dispersion point of some nondegenerate
connected subset of $X$. There is no regularity requirement on that
subset.

Suppose that **no closed subcandidate** admits the separator test
on either inherited core. That is, for every such subcandidate and
every embedding of the inherited core in Cantor space, some closed
separator inside the core has countable image closure. Then there
are at most two centres in $X$. If there are two, one belongs to
$A$ and one to $B$. Deleting all centres leaves a candidate in
which every nondegenerate connected subset has no dispersion point.

This hypothesis already follows from failure of the first alternative
in the [grid argument](two-core-grid.md). One can form the grid as
there and then delete the centres still present. The grid assertions
about arbitrary connected subsets persist by restriction.

## Two centres force the separator test

Let $p,q$ be distinct centres. Choose witnesses and let $Z_p,Z_q$
be their respective closures in $X$. Write $Z=Z_p\cup Z_q$.
This is a closed candidate. Indeed it is connected by biconnectedness
and inherits biconnectedness. A dispersion point would have to belong
to both witnesses and disperse both, contradicting
[uniqueness](../../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5CounterexampleObstruction.lean#L61).

We prove that every countable $D\subset Z$ missing both
centres admits a topological embedding in Cantor space for which
deleting any thin subset together with any compact countable
set missing both centres leaves a candidate. Here thin means
having countable image closure.

Apply the dense subspace test separately in $Z_p,Z_q$ using the
traces of $D$. This application allows a dispersion point in the
ambient closure itself. The proof of the test uses biconnectedness,
Polishness and the dense witness, and never requires the absence
of an ambient dispersion point. Extend the resulting bits to $D$
since the two traces are closed in $D$. For each bit separately,
use a distance ratio between its two closed fibres with threshold
omitted on the countable set $D$, using a constant for an empty
fibre. Include all these bits and a countable clopen base of $D$.
After deleting a thin set and a compact countable set missing
$p,q$, both closures remain connected by the dense subspace test.
The compact set restricts to a compact set in each closed space.
The two remaining connected sets are uncountable and hence must
intersect by biconnectedness of $X$. Their union is connected.

Moreover the part coming from $Z_p$ stays connected after deletion
of any further single point other than $p$, by adding that point
to the compact set. Thus only $p$ could disperse this part, and
similarly only $q$ could disperse the other. No point can disperse
their union, which is Polish by countability of the deletion. This
proves the stronger test.

## Counting the centres

If two centres both missed $A$, the result with $D=Z\cap A$ would
contradict the hypothesis, and likewise for $B$. Thus each pair
must meet both disjoint cores. This proves the bound and the location
of a pair. By [finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508)
the punctured space is a candidate. Any centre in a subset of it
would already have been a centre in $X$.

In particular in the residual space every nondegenerate connected
subset remains connected and nondegenerate after arbitrary finite
deletions, and its closure is a closed candidate. This gives no
corresponding assertion for infinite deletions and leaves the
two-core question unresolved.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
