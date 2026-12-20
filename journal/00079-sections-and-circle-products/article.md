Suppose a Hausdorff topological group $G$ contains a loop that cannot
be contracted. How little of the group can we delete to leave a totally
disconnected space?

If a countable set suffices, we can say exactly what $G$ looks like as
a space. Its path components are circles. Write $H$ for the one through
the identity. The quotient $G/H$ is a countable Hausdorff group, and
$$
                 G\cong S^1\times G/H
$$
by a homeomorphism. The underlying space of every countable Hausdorff
group occurs as the second factor. The topology determines the second factor up to homeomorphism.

## How to move a circle

The loop contains an embedded circle. Pick a point on it and translate
that point to $x$. If we move $x$ along a path to $y$, we get a free
homotopy from the circle through $x$ to the one through $y$.

Now use the [marked-circle argument](https://topologybyexample.com/journal/00078/). Two injective circle
maps with different images give independent classes in first homology,
since we can put the circle with an unshared point first. Homotopic
maps give the same class. So the moving parametrisation sweeps out
just the original circle. This accounts for the entire path component
of $x$.

Every one of these circles must meet the countable set we deleted.
That explains why the quotient is countable. To get the product we
need a continuous choice of one representative from each coset.

## Keeping the choices already made

Here the proof works for any closed first-countable subgroup of countable
index, even when the subgroup is not normal. We can even prescribe a
continuous choice on a closed set of cosets.

Imagine keeping a list of allowed open sets, one for each coset.
Nearby cosets have the same entry. At each step we tighten the
requirement on a clopen neighbourhood of one coset and keep its
representative fixed from then on. The quotient map is open, so
neighbouring cosets still have representatives meeting the tighter
condition. We can exclude all previously visited cosets other than
the one under consideration.

How can we schedule all the continuity requirements if $G$ has no
countable local base? Only the directions along the subgroup require
scheduling. We can impose the remaining restrictions by shrinking
neighbourhoods in the quotient after the choices have been made.
The paper proves the section theorem in this form for open surjections
and explains why the subgroup hypothesis suffices.
