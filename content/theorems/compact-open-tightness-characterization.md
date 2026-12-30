---
name: 'Computing compact-open tightness by $k$-covers'
kind: general
concerns:
  properties: [countable-tightness, k-lindelof, completely-regular, pseudometrizable]
status: lean
lean: TopologyByExample.BranchHedgehog.tightness_characterization
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md).
Let $Y$ be a [pseudometric space](../properties/pseudometrizable.md)
with a path whose first endpoint has an open neighbourhood
missing the other endpoint.

For an infinite cardinal $\kappa$, the compact-open function
space $C(X,Y)$ has tightness at most $\kappa$ if and only
if every [$k$-cover](../properties/k-lindelof.md) of $X$
has a $k$-subcover of cardinality at most $\kappa$.

## Proof

In one direction use the [bound obtained from a path in the target](compact-open-tightness-lower.md).
The other direction uses only
[uniform approximation on compact sets](compact-open-tightness-upper.md).
$\blacksquare$
