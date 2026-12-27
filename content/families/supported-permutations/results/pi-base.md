---
name: 'A countable union of disjoint families'
order: 9
status: lean
lean: TopologyByExample.PointwisePerm.Data.pi_bases
---
## Statement

Every $G$ has a $\sigma$-disjoint $\pi$-base and hence a
point-countable $\pi$-base.

## Proof

There are at most $|I|$ finite partial graphs of permutations.
Assign each graph its own countably infinite set of possible outputs,
all these sets pairwise disjoint. Also fix distinct inputs
$x_0,x_1,\ldots$ in $I$.

For each finite graph $q$ occurring in $G$ choose $x_{n(q)}$
outside its domain and a reserved output $y_q$ outside its range.
Refine the corresponding cylinder by requiring
$g(x_{n(q)})=y_q$. This still gives a nonempty open set.
Indeed, compose a realisation on the left with the permutation
interchanging its current value there with $y_q$.

Every nonempty open set contains one of the refined cylinders.
Two of them indexed by different graphs with the same $n(q)$
are disjoint, since they require different values at the same
input. A point therefore belongs to at most one member for each $n$. $\blacksquare$
