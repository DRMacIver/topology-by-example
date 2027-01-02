Suppose we have a sequence of sequences tending to one point. We
can take two of them, interleave their terms and still converge to
the same limit. With infinitely many sequences there may be no way
to keep even one term from each. The $\alpha$-properties measure
how much we can ask to keep.

### The information in one array

Think of the input sequences as disjoint infinite rows. For this
one array, list all the sets of row numbers on which a single
converging set can keep a tail of each row. Call this family $B$.
It is closed under taking subsets and finite unions, and contains
the finite sets. In other words, it is an ideal. Asking for
infinitely many terms or just one term in each requested row gives
two possibly larger ideals $H$ and $T$.

The strongest property, $\alpha_1$, says $B$ always contains the
entire set of row numbers. Nyikos’s $\alpha_{1.5}$ says it always
contains an infinite set. Applying the latter property also to
subsequences shows that each infinite set of row numbers has an
infinite subset in $B$.

There is a further constraint. Suppose we have disjoint nonempty blocks of
row numbers, each in $B$. For each block we can form a new row by
merging tails. If we can keep tails of infinitely many new rows,
we have kept tails of the original rows in a whole infinite union
of blocks. This argument works even for infinite blocks. The paper
gives an example showing exactly what goes wrong if we check
only finite blocks.

### Putting the information back together

The main theorem gives the complete list of conditions of this kind
on the three ideals. Necessity holds in every space. If the
pseudointersection number equals the continuum, the conditions are
also sufficient. We can prescribe a countable list of triples and
a compatible final segment of the $\alpha$-properties, then build one countable
Hausdorff Fréchet–Urysohn space displaying them all at its only
nonisolated point.

This changes how we can test a proposed implication. A failure of
the corresponding implication for abstract ideals supplies a
topological counterexample under the same cardinal hypothesis.
The method also works for rules specifying arbitrary families
of acceptable sets of row numbers.

[Optimal Row Ideals Below the Continuum](https://topologybyexample.com/journal/00132/) answers
the question raised here as TBE-OP-11786. The conclusion at the
point can consistently hold even when the pseudointersection number
is strictly smaller than the continuum.
