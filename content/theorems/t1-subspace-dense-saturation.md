---
name: 'A T₁ subspace with dense saturation'
kind: general
concerns:
  properties: [t1]
status: lean
lean: TopologyByExample.exists_t1_dense_saturation
---
## Statement

In every space $X$ there is a [T₁](../properties/t1.md)
subspace $A$ whose saturation is dense in $X$. The saturation of
$A$ is the intersection of all open sets containing $A$.

## Proof

Consider the cover by all pairs $\{x,y\}$ with
$x\in\overline{\{y\}}$, allowing $x=y$. Take a
[set $A$ of full star](separated-star-selection.md) meeting each
pair in at most one point. No two distinct points of $A$ lie in
one another's singleton closures, so $A$ is T₁.

Every point $x$ lies in a pair with some $a\in A$. If
$x\in\overline{\{a\}}$ then $x\in\overline A$. If
$a\in\overline{\{x\}}$ then every open set containing $a$ contains
$x$, so $x$ belongs to the saturation of $A$. Thus the saturation
is dense. $\blacksquare$
