---
name: "Moving loops onto the only circle in a path component"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, abelian-fundamental-group], spaces: [circle]}
status: lean
lean: TopologyByExample.CurveRank.Alone.bijective
---
## Statement

Suppose $X$ satisfies either of the following conditions.

* $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) and has
  [dimension at most one](../properties/dim-at-most-one.md).
* $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

Let $e:S^1\to X$ be a continuous injection. Suppose every continuous
injection from the [circle](../spaces/circle/index.md) into the same
path component has image $e(S^1)$. Then
$$
e_*:\pi_1(S^1,1)\to\pi_1(X,e(1))
$$
is an isomorphism.

## Proof

[Injectivity](curve-circle-fundamental-injection.md) holds without
the uniqueness hypothesis. To prove surjectivity take a loop at $e(1)$.
[Factor](curve-compact-factor.md) the loop and $e$ together through a
compact Hausdorff space $K$ mapping continuously and injectively to $X$.
Write $p$ for the lifted loop and $C$ for the lifted circle. The circle
is embedded, and injectivity implies that $C$ is the only circle in
its path component in $K$.

Suppose a segment of $p$ has endpoints on $C$ and misses some $z\in C$.
Join its endpoints by a path in $C\setminus\{z\}$. Following the segment
and returning along this new path gives a loop whose image contains
no circle, since it misses $z$. Its image is therefore
[weakly contractible](no-circle-weak-contraction.md). Thus the segment
is homotopic relative to its endpoints to the new path.

Put $T=p^{-1}(C)$, a compact subset of $[0,1]$. Let $P$ consist of
those $t\in T$ for which the initial segment up to $t$ can be moved
onto $C$ by a homotopy fixing its endpoints. We have $0\in P$.
Each time has an interval neighbourhood on which $p$ misses some
point of $C$. By the segment argument in either direction, all times
of $T$ in this neighbourhood agree on membership in $P$. Thus $P$
and $T\setminus P$ are both compact.

If $T\setminus P$ is nonempty, let $b$ be its minimum and $a$ the
maximum of $P\cap[0,b]$. The segment from $a$ to $b$ meets $C$ only
at its endpoints, so misses some point of $C$. The segment argument
now puts $b$ in $P$, a contradiction. Hence $1\in P$. Parametrising
the resulting loop on $C$ by $S^1$ and composing the homotopy with
$K\to X$ gives the desired preimage. $\blacksquare$
