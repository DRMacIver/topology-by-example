Take a countable $T_1$ space with just one nonisolated point $x$.
Consider sets of isolated points. Such a set *converges* to $x$ if
each neighbourhood of $x$ contains all but finitely many of its points.
Record every set missing a neighbourhood of $x$. A set converges to $x$
precisely when it meets each recorded set finitely. If the space is Fréchet–Urysohn, the recipe works in
reverse too. Meeting every converging set finitely recovers exactly
the sets we recorded.

This operation on families of sets is called taking the *orthogonal*.
An ideal is Fréchet if taking its orthogonal twice gives the ideal
back. Guevara and Uzcátegui studied a class built from the ideal of
finite sets by countable direct sums and orthogonals. They asked
whether every Fréchet Borel ideal with Borel orthogonal belongs to
that class. The answer is **yes**.

### The tree outside the class

Suppose the Fréchet ideal is analytic. Outside the class we can
assign distinct points to the finite sequences of natural numbers
with two opposite properties.

* Along each infinite branch the set of labels belongs to the ideal.
* On every well-founded tree the set of labels belongs to the
  orthogonal.

The orthogonal can therefore recognise which trees have no infinite
branch. This makes it complete coanalytic. Inside the class, both
sides have the much lower complexity $F_{\sigma\delta}$, a countable
intersection of countable unions of closed sets.

### What separates the two cases

The proof asks whether countably many subsets of the ground set
suffice to separate every pair of opposing sets, allowing finite
errors. If they do, use their characteristic functions as the
coordinates of a map to Cantor space. The accumulation points of
the two families have disjoint colours. A region with just one
colour left can be decomposed into a direct sum. If decomposition
stops, it leaves a closed set on which both colours are dense.
That is where the tree grows.

If countable separation fails, the proof needs a different tool.
An ultrafilter criterion tells us when every member of the
orthogonal is contained in some member of a countable list from
a prescribed ideal. Failure of this covering condition supplies
the successors of each node of the tree.

### From ideals back to sequences

In a countable Fréchet–Urysohn space with analytic topology,
convergence at each point is either $F_{\sigma\delta}$ or complete
coanalytic. The same case holds whether we test sets or ordinary
sequences, including repeated terms. No separation axiom is needed.

The covering criterion also gives a strengthening of the
[partial transversal dichotomy](https://topologybyexample.com/properties/partial-transversal-dichotomy.html).
Suppose that each of countably many rows converges to $x$, but
no set converging to $x$ meets infinitely many rows in infinite
sets. We can delete just finitely many points per row so that
every set converging to $x$ meets only finitely many of the
remaining rows. The deletions work simultaneously for all the
converging sets, even when convergence is complete coanalytic.
