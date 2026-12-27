---
name: Countable products of Alster spaces are Lindelöf
kind: general
concerns: {properties: [alster, lindelof]}
status: lean
lean: TopologyByExample.Alster.pi_nat
---
## Statement

For any sequence of [Alster](../properties/alster.md) spaces $X_n$, the product $\prod_n X_n$ is [Lindelöf](../properties/lindelof.md).

## Proof

Take a proper countably complete filter on the product. For
$n=0,1,\ldots$ refine the current filter so that its image at coordinate
$n$ contains all neighbourhoods of a compact set $K_n\subseteq X_n$.
At each step this is possible while keeping the filter proper and
countably complete by the [filter criterion](alster-filter-criterion.md).
Apply the criterion to the projection and adjoin the inverse images
of the resulting filter. As in the [two-factor proof](alster-implies-productively-lindelof.md),
these generate a proper countably complete filter.

Every finite collection of sets from the successive filters lies in a
single stage. The union of the filters is therefore a proper filter.
Extend it to an ultrafilter. In each coordinate the projected ultrafilter
contains all neighbourhoods of $K_n$, hence converges to a point of $K_n$
by compactness. The tuple of these limits is a cluster point of the
original filter. This proves [Lindelöfness](../properties/lindelof.md). $\blacksquare$
