---
name: 'Point-finite bases and increasing chains of open sets'
kind: implication
hypotheses: [no-infinite-discrete-subspace, point-finite-base]
conclusion: noetherian
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.noetherian_of_pointFinite
---
## Statement

A space with a [point-finite base](../properties/point-finite-base.md)
and [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [Noetherian](../properties/noetherian.md).

## Proof

Otherwise the [subsequence argument](no-infinite-discrete-subspace-t-half-imply-noetherian.md)
gives points $x_0,x_1,\ldots$ such that $x_{i+1}$ lies in the closure of
$\{x_i\}$ and $x_i$ lies outside the closure of $\{x_{i+1}\}$.
The [number of basic neighbourhoods](point-finite-base-specialisation-rank.md)
then strictly decreases at each step, which is impossible. $\blacksquare$
