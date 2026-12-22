---
value: true
status: lean
lean: TopologyByExample.OrdinalLayers.sober
---
## Proof

Let $C$ be a nonempty irreducible closed set. If $C\cap Y$ is dense
in $C$, it is irreducible too. Any two open sets meeting $C\cap Y$
intersect in an open set meeting $C$ and hence $C\cap Y$.
As [the original subspace](contains-beta-nat.md) is Hausdorff, this
makes $C\cap Y$ a singleton whose closure is $C$.

Otherwise choose an open $U$ with $C\cap U$ nonempty and disjoint from
$Y$. Choose a point of $C\cap U$ with label of least cardinality.
In its copy, depth and interval take the first point $p$ belonging to
$C\cap U$. Its label $L$ still has that least cardinality, since
earlier labels are subsets of later ones.

We check that $V=(X\setminus C)\cup\{p\}$ is open by the
[four conditions](index.md). Along each root sequence, adding an
auxiliary point adds at most an isolated index to the inverse image.
In its interval, the trace of $U$ up to and including $p$ is an open
neighbourhood of $p$ contained in $V$. For a map in the third condition,
openness below the last index follows from the interval traces. Only
a last index mapped to $p$ needs a further check. In this case every
earlier point of the map has a label of smaller cardinality than $L$,
so the inverse image of $U$ is a neighbourhood of the last index
contained in the inverse image of $V$. Finally, if $L$ is finite,
$\bigcap L$ lies in $U\cap Y$ and hence outside $C$.

Thus $p$ is isolated in $C$. Every nonempty relatively open set in $C$
meets $\{p\}$ by irreducibility, so the closure of $p$ is $C$.
$\blacksquare$
