---
value: true
status: lean
lean: TopologyByExample.ArensSpace.countableKNetwork
---
A compact set $K$ contains isolated points from only finitely many columns. Indeed, select one such point of $K$ from every column in which one occurs. The selected set is closed since its complement misses at most one isolated point from each column and contains every $y_m$. It is discrete, so compactness forces it to be finite.

For each $n$, take the subspace consisting of $z$, all $y_m$, and the first $n$ columns. It is a finite union of convergent sequences with their limits, hence compact. It is also countable and Hausdorff, so it is [second countable](../../theorems/countable-locally-compact-t2-implies-second-countable.md). The union of countable bases for these subspaces is a countable $k$-network. Indeed every compact set lies in one of the subspaces, where finitely many base members suffice to cover it inside any prescribed open neighbourhood. $\blacksquare$
