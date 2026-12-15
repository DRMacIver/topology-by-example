---
name: Disjoint open refinements near a zero-dimensional subspace
kind: general
concerns: {properties: [zero-dimensional, regular, second-countable]}
status: lean
lean: TopologyByExample.EuclideanEmbeddable.disjoint_cover
---
## Statement

Let $S$ be a [zero-dimensional](../properties/zero-dimensional.md)
subspace of a [regular](../properties/regular.md)
[second-countable](../properties/second-countable.md) space $X$.
Every countable open cover of $X$ has a countable pairwise disjoint
family of open subsets of $X$ refining the cover and covering $S$.

## Proof

For nonempty $S$, take a countable cover by relatively clopen
sets $P_n$, each contained in a member $U_n$ of the given cover.
This is possible since $S$ is Lindelöf.

Each $P_n$ and $S\setminus P_n$ miss each other's closures in $X$.
They have disjoint open neighbourhoods, since every subspace of $X$
is again regular and second-countable and therefore normal.
Write $O_n$ for the neighbourhood of $P_n$. Thus
$\overline{O_n}\cap S=P_n$.

The open sets
$$
(O_n\cap U_n)\setminus\bigcup_{k<n}\overline{O_k}
$$
are pairwise disjoint and cover $S$, since each point of $S$ belongs
to the set corresponding to the first $P_n$ that contains it.
For empty $S$ use the empty family. $\blacksquare$
