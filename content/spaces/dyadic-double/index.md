---
name: The dyadic double of the Higman group
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.DyadicDouble.nonempty}
  - {condition: finite-rational-homology, status: lean, lean: TopologyByExample.DyadicDouble.finiteRational}
lean:
  type: TopologyByExample.DyadicDouble.Space
  module: TopologyByExample.Spaces.DyadicEuler
forms:
  subject: the dyadic double of the Higman group
---
## Definition

Let $H$ be [Higman's group](../higman-four-block-complex/abelian-fundamental-group.md),
with generators $a,b,c,d$ in cyclic order and $bab^{-1}=a^2$.
Choose an embedding in $H$ of the fundamental group of the
[two-sided tower of circles](../circle-tower/index.md) and call
its image $B$. Such an embedding exists. The tower group is
[abelian](../circle-tower/abelian-fundamental-group.md), so it agrees
with the tower's [first homology](../circle-tower/torsion-free-homology.md),
the additive group $\mathbb Z[1/2]$. One can send $1/2^n$ to
$b^{-n}ab^n$ for $n\ge 0$. Each of these elements has infinite order
and the next squares to it.

Take the [finite step functions](../step-induced-labels/index.md)
on $[0,1)$ with values in $H$ and the metric of measure of disagreement.
Write $E$ for this space. Let $X=H\backslash E$ and $Y=B\backslash E$
be the orbit spaces under left multiplication by constants and write
$f:Y\to X$ for the natural projection.

Take two disjoint copies $X_0,X_1$ of $X$ and one copy of $Y$.
A set is open in the double $D$ if its three traces $U_0,U_1,V$ are
open in the respective spaces and
$$
f^{-1}(U_0\cup U_1)\subseteq V.
$$

## Description

This [aspherical](aspherical.md) space has
[finitely generated fundamental group](finitely-generated-fundamental-group.md)
and [trivial first homology](trivial-first-homology.md). Its second
integral homology is [not finitely generated](finitely-generated-homology.md).
Nevertheless its [Euler characteristic](euler-characteristic-zero.md)
is defined and equals two.
