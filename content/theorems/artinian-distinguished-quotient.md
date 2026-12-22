---
name: A distinguished closed point detected in a finite quotient
kind: general
concerns:
  properties: [t0, finitely-many-open-sets, has-closed-point, collectionwise-hausdorff,
    van-douwen-d-space, nontrivial-point-stabilizers]
  operators: [kolmogorov-quotient]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.distinguished_of_quotient
---
## Statement

Suppose $Y$ has a [closed point](../properties/has-closed-point.md),
is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
fails the [D-space condition](../properties/van-douwen-d-space.md)
and has a point with [trivial stabilizer](../properties/nontrivial-point-stabilizers.md).
If its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
$X$ is finite, $X$ has a distinguished closed point $d$ in the
following sense.

* Some other point of $X$ is closed.
* Every pair of distinct closed points of $X$ with a common
  generisation includes $d$.

## Proof

View $Y$ as a family of indiscrete fibres over $X$. Each point of
the finite T₀ space $X$ specialises to a closed point. If every
closed point had a singleton fibre, the
[closed discrete kernel criterion](indiscrete-fibres-closed-kernels.md)
would give the D-space condition. Choose a closed point $d$ with a
nonsingleton fibre.

Two nonsingleton fibres would give
[nontrivial stabilizers everywhere](sparse-marked-indiscrete-fibres.md)
by exchanging points within one fibre while fixing all points outside
it. Hence all fibres away from $d$ are singletons. A
[closed point of $Y$](indiscrete-fibres-closed-isolated.md) projects
to a closed point other than $d$. Two such distinct closed points in
$X$ cannot have a common generisation by the
[collectionwise Hausdorff criterion](indiscrete-fibres-collectionwise-hausdorff.md).
$\blacksquare$
