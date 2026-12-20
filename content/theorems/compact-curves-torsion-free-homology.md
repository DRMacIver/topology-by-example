---
name: Torsion in integral homology tested on compact supports
kind: general
concerns:
  properties: [collectionwise-hausdorff, pseudonormal, dim-at-most-one, has-countable-dispersion-set, torsion-free-homology]
status: lean
lean: TopologyByExample.CompactCurveTests.homology
---
## Statement

Let $X$ be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
or [pseudonormal](../properties/pseudonormal.md). Suppose every point
specialises to a closed point and $X$ either has
[dimension at most one](../properties/dim-at-most-one.md) or admits a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

Degree zero is free abelian on the path components. In positive
degree let $v$ be a homology class with $nv=0$ for some $n>0$.
[Lift the class and its relation](finite-homology-support.md) to a
compact metrizable space $A$. Thus $f_*w=v$ for some $f:A\to X$
with $nw=0$.

By the [compact support argument](compact-curves-aspherical.md),
the closure of $f(A)$ is homotopy equivalent to a Hausdorff space of
dimension at most one. It therefore has
[torsion-free homology](weak-hausdorff-dimension-one-torsion-free-homology.md).
The image of $w$ in that closure is zero, so $v=0$. $\blacksquare$
