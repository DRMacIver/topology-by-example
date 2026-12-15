---
name: A space that is strongly 2-homogeneous and not T₁ is indiscrete
kind: implication
hypotheses:
- strongly-2-homogeneous
- ~t1
conclusion: indiscrete
status: lean
lean: TopologyByExample.ForbiddenTriples.s1_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s1_2 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is strongly 2-homogeneous](../properties/strongly-2-homogeneous.md) and [is not T₁](../properties/t1.md), then $X$ [is indiscrete](../properties/indiscrete.md).

## Proof

Suppose $U$ were a nonempty proper open set and choose $u\in U$
and $v\notin U$. For every pair $x\ne y$, strong 2-homogeneity gives
a homeomorphism $h$ of $X$ taking $u$ to $x$ and $v$ to $y$. Then
$h(U)$ is open, contains $x$ and misses $y$. For each fixed $y$ these
sets cover $X\setminus\{y\}$ and lie in it, so $\{y\}$ is closed.
This contradicts the failure of the T₁ property. $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is not indiscrete and is strongly 2-homogeneous.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is not indiscrete and is not T₁.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is strongly 2-homogeneous and is not T₁.
