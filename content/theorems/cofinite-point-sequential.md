---
name: Sequentiality of a cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.CofinitePoint.sequential_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ has the [sequential property](../properties/sequential.md) if and only if $X$ does.

## Proof

If $X$ is sequential, a sequentially closed set in the extension has
closed trace on $X$. It also contains the new point whenever that point
is in its closure, by the [sequence argument](cofinite-point-frechet-urysohn.md).
This makes it closed. Conversely, adjoin the new point to any sequentially
closed subset of $X$. The resulting set is sequentially closed since a
sequence converging to an old point is eventually in $X$. If the extension
is sequential, the enlarged set is closed and so is its trace on $X$. $\blacksquare$
