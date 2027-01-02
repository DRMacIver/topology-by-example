A row of points converges to $p$. So does a second row, and a third,
and every row in a countable array. Put all the rows together and
convergence can fail. Perhaps discarding a finite initial segment of
each row fixes the problem. Perhaps one must pass to sparse subsequences.

The [three row ideals](https://topologybyexample.com/journal/00122/) record
exactly which subfamilies of rows can be treated in three ways. One set
converging to $p$ must contain a tail of every required row, meet each
in an infinite set, or simply meet each. Call the ideals $B$, $H$, $T$
in order of increasing freedom.

### A family of partial functions suffices

Number the positions in each row. Each partial function chooses one
forbidden position in some of the rows. A collection of choices is
admissible if it hits each forbidden graph only finitely often.

This rule describes all possible triples. Even rows which share points
can be replaced by disjoint rows in a countable Hausdorff
Fréchet–Urysohn space with a single nonisolated point. There is a
subtlety here. Trimming finitely many positions per row does no harm
to the first two ideals. But one shared point could have supplied all
the hits for the third. We give a way of restoring exactly the lost
hits by adding finitely many labelled positions per row.

### The first ideal is special

A family $B$ occurs as the first ideal precisely when there is a
family of functions on the natural numbers for which
$$
 E\in B \quad\Longleftrightarrow\quad
 \text{the functions have a common eventual bound on }E.
$$
If every ideal can be obtained this way, *every* triple of nested
ideals can be obtained simultaneously. Interleave two arrays. For
cofinite capture both halves must work, whereas an infinite intersection
or a single hit can come from either half. This lets us shrink the first
ideal to any smaller ideal of bounded restrictions while preserving
both later ideals.

For a concrete distinction, partition the integers into blocks of sizes
$1,2,3,\dots$. Take the family of sets whose intersection sizes with
the blocks have a common finite bound, depending on the set. In ZFC
this ideal can occupy both later positions, with the finite sets as
first entry. In the Cohen model it cannot occupy the first position
in *any* triple. Indeed, for every possible first ideal in this model,
whenever a domain lies outside the ideal, each partition of that domain
into finite blocks admits a set still outside the ideal that meets
each block at most once.

When the bounding number is the continuum we obtain an exact closure
test, expressed entirely in terms of the first ideal and nesting.
Take a subfamily of the first ideal smaller than the bounding number.
Call a set orthogonal to it if it meets each member only finitely.
The test requires every set orthogonal to all these orthogonal sets
to belong to the first ideal.
