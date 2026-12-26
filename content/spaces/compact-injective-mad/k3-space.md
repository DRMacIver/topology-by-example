---
value: false
status: lean
lean: TopologyByExample.InjectiveMAD.not_kThree
---
We show that $X$ meets each compact Hausdorff subspace of its compactification
in a relatively closed set. Since [infinity lies in the closure of $X$](sequential.md),
$X$ is not closed, so the compactification is not a $k_3$-space.

*Compact sets in $X$.* Call a block a *supporting block* of $S \subseteq X$ if it meets $S$
infinitely. A closed set contains the labels of all its supporting blocks.
A compact subset of $X$ is [closed](kc-space.md) and countable, since
[each point has a countable open neighbourhood](sequential.md). Its
supporting blocks are therefore at most countably many by injectivity of
the labelling. In fact there are only finitely many. Otherwise list them
as $A_0,A_1,\ldots$ and choose a point of the compact set in each $A_n$
outside the earlier blocks. Almost disjointness permits these choices,
and the chosen points are distinct. Maximality gives a block containing
infinitely many of them. It must be on the list, which is impossible.

*Compact neighbourhoods.* Suppose $S$ is closed in $X$ and each point of $S$ has a compact
neighbourhood in $S$. If $S$ had infinitely many supporting blocks,
some block $A$ would contain infinitely many of their labels. These
labels belong to $S$, so $\ell(A)$ also belongs to $S$. A compact
neighbourhood of $\ell(A)$ in $S$ contains a relatively open neighbourhood
which contains all but finitely many of those labels. For each such label
the latter neighbourhood contains all but finitely many points of the
corresponding block in $S$. This gives the compact neighbourhood infinitely
many supporting blocks, a contradiction.

Consequently $S$ is compact. Outside its finitely many supporting blocks it
has only finitely many points, by maximality. Each block together with its
label is compact, so $S$ is a closed subset of a compact set.

*The compact Hausdorff test.* If $K$ is a compact Hausdorff subspace of the compactification,
then $S=K\cap X$ is closed in $X$ by the [KC property](kc-space.md).
It has compact neighbourhoods as an open subspace of $K$. Hence $S$
is compact and therefore closed in $K$. $\blacksquare$
