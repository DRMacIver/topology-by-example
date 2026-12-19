---
name: Covering a sequential space by sets that meet no two disjoint open sets
kind: general
concerns:
  properties: [sequential, density-at-most-c]
status: lean
lean: TopologyByExample.OrbitRestrictions.cover_of_sequential
---
## Statement

A [sequential](../properties/sequential.md) space $X$ of
[density at most $\mathfrak c$](../properties/density-at-most-c.md)
has a cover of cardinality at most $\mathfrak c$ such that no member
meets two disjoint open subsets of $X$.

## Proof

For a sequence of sets $A_n$ with this property, form the set of all
limits of sequences $(x_n)$ with $x_n\in A_n$. If two open sets meet
this set of limits, each meets $A_n$ for every sufficiently large $n$.
They therefore intersect.

Start with the singletons of a dense set of size at most $\mathfrak c$.
At each successor stage adjoin all sets obtained by the operation above
and take unions of the families at limit stages. Through stage $\omega_1$
the size remains at most $\mathfrak c$, since
$\mathfrak c^{\aleph_0}=\mathfrak c$ and $\aleph_1\le\mathfrak c$.

Every sequence from the union of the final family selects its terms
from sets already present at some common countable stage. All its
limits thus belong to the union. The union is sequentially closed,
hence closed, and contains the original dense set. $\blacksquare$
