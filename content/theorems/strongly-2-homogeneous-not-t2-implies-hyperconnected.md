---
name: A space that is strongly 2-homogeneous and not Hausdorff is hyperconnected
kind: implication
hypotheses:
- strongly-2-homogeneous
- ~t2
conclusion: hyperconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.s1_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s1_1 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is strongly 2-homogeneous](../properties/strongly-2-homogeneous.md) and [is not Hausdorff](../properties/t2.md), then $X$ [is hyperconnected](../properties/hyperconnected.md).

## Proof

Suppose $U,V$ were disjoint nonempty open sets. Choose $u\in U$
and $v\in V$. For any distinct $x,y\in X$, strong 2-homogeneity gives
a homeomorphism $h$ of $X$ with $h(u)=x$ and $h(v)=y$. Then $h(U)$
and $h(V)$ are disjoint open neighbourhoods of $x$ and $y$. This would
make $X$ Hausdorff. $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is not hyperconnected and is strongly 2-homogeneous.
* [The odd–even topology](../spaces/odd-even/index.md) is not hyperconnected and is not Hausdorff.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is strongly 2-homogeneous and is not Hausdorff.
