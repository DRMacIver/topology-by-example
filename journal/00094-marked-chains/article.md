If a prime $p$ divides the order of a finite fundamental group,
where should we look for it in the integral homology of the space?
For an aspherical space there is an answer in terms of a little
permutation action. Pick a subgroup $H$ of order $p$ and let it
act by left multiplication on the left cosets of $H$ in the
fundamental group. Count the cosets fixed by all of $H$. If there
are $k$, then homology contains an element of order $p$ in each
of the degrees
$$
                     2k-1,\quad 4k-1,\quad 6k-1,\quad \ldots .
$$
The coset $H$ itself ensures that the list starts in positive degree.

In fact the count can be made in a finite quotient of the fundamental
group. For this to work, the subgroup of order $p$ in the quotient
must lift by a homomorphism to the fundamental group. The rest of
the group upstairs may be infinite.

## Keeping the paths

Asphericity means that the homotopy groups in degrees two and higher
vanish at every point. The classical connection between this condition
and group homology goes back to Eilenberg and Mac Lane. One attraction
of working directly with singular simplices is that we can use this
connection without imposing any local conditions on the space.

In the path component of a chosen point $x$, keep a path from $x$ to
one vertex of each simplex, up to homotopy fixing its endpoints.
The simplex tells us how to continue that path to any other vertex.
This makes it possible to take faces without losing the path data.
Loops at $x$ change the marking, and identifying all the resulting
translates recovers ordinary singular chains.

Meanwhile the marked simplices themselves can be coned to a single
marked vertex. The first step uses the path we kept. The next step
uses the homotopy between two paths supplied by a marked edge.
Thereafter every extension we need amounts to filling a sphere of
dimension at least two. This is where asphericity enters.

## Two ways to use the marks

For abelian fundamental groups, we can identify translates one
generator at a time. Each new independent generator combines the
old families of cycles in two consecutive degrees. Pascal’s rule
then gives the rational ranks $\binom rj$ in degree $j$ for a path
connected aspherical space with finitely generated abelian fundamental
group of free rank $r$. With a free abelian group the cycles even
give integral bases.

For the prime-order test, take a polygon for each coset, with the
finite quotient permuting and rotating the polygons. The fixed cosets
give a product of $k$ polygons with a single top cell in degree $2k$.
An integer count on the whole product detects the contribution of
this cell modulo $p$. Summing translates in the polygon complex
then rules out a filling one degree lower in ordinary singular chains.
Repeating the factors gives the entire list of degrees. The sum takes
place where the action is finite, which explains why an infinite
fundamental group presents no difficulty.
