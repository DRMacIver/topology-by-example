---
name: "Euler characteristic zero and the first Betti number"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, path-connected, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.CurveRank.euler_iff_rank
---
## Statement

Suppose $X$ satisfies either of the following conditions.

* $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) and has
  [dimension at most one](../properties/dim-at-most-one.md).
* $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

If $X$ is also nonempty and [path connected](../properties/path-connected.md),
it has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
if and only if $\dim_{\mathbb Q}H_1(X;\mathbb Q)=1$.

## Proof

Integral homology vanishes in degrees at least two in both the
[weak Hausdorff case](weak-hausdorff-dimension-one-higher-homology.md)
and the [countable dispersion case](unique-limits-dispersion-higher-homology.md).
The same holds over $\mathbb Q$, since clearing denominators turns a
rational cycle into an integral one and a bounding chain can be divided
by the same integer.

In degree zero, nonemptiness and path connectedness give one copy of
$\mathbb Q$. Thus whenever the first Betti number is finite the Euler
characteristic is $1-\dim_{\mathbb Q}H_1(X;\mathbb Q)$. Finiteness is
required for vanishing Euler characteristic, giving the equivalence. $\blacksquare$
