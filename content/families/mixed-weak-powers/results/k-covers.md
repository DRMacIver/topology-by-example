---
name: 'The countable subcover property for k-covers'
order: 18
status: lean
lean: TopologyByExample.WeakProduct.Switch.k_lindelof_iff
---
## Statement

The space $M(G,I,L)$ is [k-Lindelöf](../../../properties/k-lindelof.md)
if and only if $I$ is countable and $G$ is separable.

## Proof

*From the two countability conditions to k-Lindelöfness.* We have a
countable base, inherited from the countable product of second
countable factors. For each finite union of base sets lying inside
some member of the $k$-cover, choose one such member. Compactness
ensures the resulting countable subfamily is still a $k$-cover.

*From k-Lindelöfness to separability of the factor.* Every k-Lindelöf
space is Lindelöf. Indeed, if an open cover has no finite subcover,
its finite unions form a $k$-cover. Projecting onto one coordinate and
sending $\star$ to $1$ maps $M(G,I,L)$ continuously onto $G$. Thus
$G$ is Lindelöf and metrizable, hence separable.

*From k-Lindelöfness to countability of $I$.* Suppose instead that
$I$ is uncountable. Choose $\aleph_1$ disjoint countably infinite
rows of coordinates, each enumerated by $\mathbb N$, and label the
rows by distinct infinite binary sequences. Let $P(i,n)$ be the
clopen set where the first $n$ positions of row $i$ have all changed
activity from $b$. Take the open complements of
$$
 P(i,n)\cup P(j,n)
$$
for all distinct rows whose labels agree on the first $n$ bits.
Each such open set is proper, since any finite list of activity
changes is possible.

These sets form a $k$-cover. For each compact $K$ and each $i$, the
sets $P(i,n)$ decrease to the empty set by finite support. Hence one,
say $P(i,n_i)$, misses $K$. Two rows $i,j$ have the same $n_i=n_j$
and the same prefix of that length, since there are only countably
many finite binary strings. Their open set contains $K$.

Now take a countable subfamily and list the rows in its defining
pairs without repetition. For each listed $i$ choose $N_i$ at least
as large as the common prefix length with each earlier label. Form
a compact set from $b$ and one tuple per listed row, interchanging
$1$ and $\star$ at the first $N_i$ positions of that row alone. It is
compact because every neighbourhood of $b$ contains all but finitely
many of these tuples. No selected member contains this compact set.
For a defining pair the tuple of its later row belongs to the omitted
union. This contradicts k-Lindelöfness. $\blacksquare$
