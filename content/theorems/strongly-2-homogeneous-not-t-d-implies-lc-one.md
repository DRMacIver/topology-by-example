---
name: A space that is strongly 2-homogeneous and not $T_D$ is $LC^1$
kind: implication
hypotheses:
- strongly-2-homogeneous
- ~t-d
conclusion: lc-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T088
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T088 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is strongly 2-homogeneous](../properties/strongly-2-homogeneous.md) and [is not $T_D$](../properties/t-d.md), then $X$ [is $LC^1$](../properties/lc-one.md).

## Proof

$X$ [is not T₁](t1-implies-t-d.md), [is not Hausdorff](t2-implies-t1.md), and [is hyperconnected](strongly-2-homogeneous-not-t2-implies-hyperconnected.md). It follows that $X$ [is indiscrete](strongly-2-homogeneous-not-t1-implies-indiscrete.md), [is perfectly normal](indiscrete-perfectly-normal.md), and [is completely normal](perfectly-normal-implies-completely-normal.md).

It follows that $X$ [is hereditarily connected](hyperconnected-completely-normal-implies-hereditarily-connected.md), [is locally contractible](hereditarily-connected-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). Thus $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is not $LC^1$ and is strongly 2-homogeneous.
* [The double pointed cocountable topology](../spaces/double-pointed-cocountable/index.md) is not $LC^1$ and is not $T_D$.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is strongly 2-homogeneous and is not $T_D$.
