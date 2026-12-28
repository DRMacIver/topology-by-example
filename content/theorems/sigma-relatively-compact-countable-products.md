---
name: Lindelöfness of countable products of σ-relatively compact spaces
kind: general
concerns: {properties: [sigma-relatively-compact, lindelof]}
status: lean
lean: TopologyByExample.CoverGames.SigmaRelative.pi_nat
---
## Statement

If $X_n$ is [σ-relatively compact](../properties/sigma-relatively-compact.md) for every $n\in\mathbb N$, the product
$\prod_n X_n$ is [Lindelöf](../properties/lindelof.md).

## Proof

As in the [binary product argument](sigma-relatively-compact-implies-productively-lindelof.md),
consider a proper countably complete filter on the product. Successively
[refine](sigma-relatively-compact-refine-map.md) along the projections,
one coordinate per step. The union of this increasing sequence of proper
filters is a proper filter, so extends to an ultrafilter.
Its projection to each coordinate converges by the corresponding
refinement. Choosing one limit in each factor gives a limit of the
ultrafilter, hence a cluster point of the original filter. $\blacksquare$
