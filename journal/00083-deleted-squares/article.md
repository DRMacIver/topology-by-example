Take an uncountable set of isolated points in a compact space.
Every pair of distinct points from this set is itself an open
singleton in the deleted square. What could prevent us from giving
uncountably many of these pairs different values with a continuous
real function?

In his 2023 survey V. V. Tkachuk asked whether there could be a nonmetrizable
compact Hausdorff space $X$ in ZFC for which every continuous real
function on
$$
\{(x,y)\in X^2:x\ne y\}
$$
has countable range. He also asked whether $X$ would have to be
separable, and whether at least the countable chain condition
would follow, even for $\sigma$-compact Tychonoff spaces.

Both examples here start with the reals as isolated points.
Every dense set must contain them all, so separability and
metrizability are out of reach for the compact space. The open
singletons also violate the countable chain condition. Yet every
continuous function on the deleted square with values in *any*
metric space takes only countably many values.

To see how this can happen, imagine a table with the entries
on its diagonal missing. In our spaces there is a point $p$ whose
every neighbourhood has countable complement. In row $x\ne p$,
continuity in column $p$ forces all but countably many entries
to have the same value as the entry in that column.

That still leaves room for uncountably many exceptions. Even a
single exception per row could do it. Look for exceptional pairs
$(x_i,y_i)$ in distinct rows and distinct columns. Ask that whenever
we take two, at least one of the two other corners of their rectangle
has its ordinary row value. To make sense of these comparisons we
can fill the diagonal arbitrarily.

Now suppose these exceptions differ from their ordinary values by
at least some fixed positive distance. Can the pairs accumulate at
$(a,b)$? If $a\ne b$, continuity makes all entries in a sufficiently
small rectangle about $(a,b)$ closer than that distance to one
another. Put two of the pairs in this rectangle. In the row containing
the ordinary corner, the two entries are too far apart. The only
possible accumulation points are on the missing diagonal.

The first construction arranges for every uncountable matching of
isolated points to have an accumulation point **off** the diagonal.
It uses a maximal almost disjoint family of sets of reals. A single
rational number between the two coordinates of infinitely many
matched pairs ensures that the two limit points we get are distinct.
The paper explains how maximal matchings then confine the exceptions on
the isolated pairs to countably many columns, and how density
handles all the added points.

There is a price to this choice of family. The point $p$ is in the
closure of the isolated points, yet no sequence of them converges to
it. The second construction replaces maximality by a choice of distinct
real limits. A countable sample from an uncountable matching gives a
continuum of possible limit pairs in the ordinary plane. That is enough
choice to keep the limits distinct all the way through the construction.
Now every closure point is accessible by a sequence, and the same
argument still controls the functions on the deleted square.
