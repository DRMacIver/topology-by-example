---
value: true
status: lean
lean: TopologyByExample.OrdinalLayerChain.size
---
## Proof

There are at most $2^{\mathfrak c}$ ultrafilters on $\mathbb N$, since
each is a family of subsets of $\mathbb N$. There are also at most
$2^{\mathfrak c}$ open sets in $\beta\mathbb N$. An open set is
determined by the [basic open sets](../stone-cech-naturals/index.md)
it contains, and these are indexed by subsets of $\mathbb N$.

Every retained family consists of open sets, since this holds at
depth zero and each subsequent family is a subset of an earlier one.
Thus each retained interval has at most $2^{\mathfrak c}$ points.
At depth zero there are at most $2^{\mathfrak c}$ intervals in each
copy, one for each neighbourhood family. If the bound holds at one
depth, the number of labels there is again at most $2^{\mathfrak c}$,
giving the bound at the next depth.

There are only countably many copies and depths, and adjoining the
countable chain preserves the bound. $\blacksquare$
