---
name: 'A $T_1$ space with a disconnected quasicomponent and neither transversal dichotomy'
kind: general
concerns:
  properties:
  - t1
  - full-transversal-dichotomy
  - partial-transversal-dichotomy
  - abelian-fundamental-group
  - semilocally-simply-connected
  - torsion-free-fundamental-group
  - torsion-free-homology
  - trivial-first-homology
  - connected-quasicomponents
  - cozero-complemented
  - k1-space
  - k2-space
  - countable-chain-condition
  - countable-extent
  - weakly-lindelof
  operators: [sum]
  spaces: [homogeneous-star-extension, few-maps-limits, discrete-reals, cantor-cube-continuum]
status: lean
lean: TopologyByExample.Alpha.simultaneous_failures
---
## Statement

There is a [$T_1$](../properties/t1.md) space $X$ failing both the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
and the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
in which all the following hold.

* $X$ is [not semilocally simply connected](../properties/semilocally-simply-connected.md).
  For some $x,y\in X$, $\pi_1(X,x)$ is
  [nonabelian](../properties/abelian-fundamental-group.md) and
  $\pi_1(X,y)$ [has torsion](../properties/torsion-free-fundamental-group.md).
  The [first integral homology group is nonzero](../properties/trivial-first-homology.md)
  and some [integral homology group has torsion](../properties/torsion-free-homology.md).
* $X$ has a [disconnected quasicomponent](../properties/connected-quasicomponents.md)
  and is [not cozero complemented](../properties/cozero-complemented.md).
  It is neither a [$k_1$-space](../properties/k1-space.md) nor a
  [$k_2$-space](../properties/k2-space.md).
* $X$ [fails the countable chain condition](../properties/countable-chain-condition.md),
  has [uncountable extent](../properties/countable-extent.md) and is
  [not weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

Form the [disjoint sum](../operators/sum.md)
$$
X=(H\sqcup F)\sqcup(D\sqcup C).
$$
Each of the four clopen summands supplies one group of failures.

*Transversals.* Take the [Cantor cube](../spaces/cantor-cube-continuum/index.md)
$C=2^{\mathbb R}$. As in the
[clopen extension construction](transversal-clopen-extension.md),
both dichotomies fail on $C$ and hence on $X$.

*Loops and homology.* Let $H$ be the
[uniquely homogeneous extension of four spaces](../spaces/homogeneous-star-extension/index.md).
It has a [nonabelian fundamental group](../spaces/homogeneous-star-extension/abelian-fundamental-group.md),
a [fundamental group with torsion](../spaces/homogeneous-star-extension/torsion-free-fundamental-group.md)
and [arbitrarily small essential loops at a point](../spaces/homogeneous-star-extension/semilocally-simply-connected.md).
A loop based in $H$ and any based homotopy of that loop stay in $H$,
since their domains are connected. Thus the fundamental groups at
these points are unchanged. Every neighbourhood in $X$ of the point
with small essential loops meets $H$ in a neighbourhood there, so it
still contains such a loop. See the sum theorems for
[abelian fundamental groups](sum-abelian-fundamental-group.md),
[torsion-free fundamental groups](sum-torsion-free-fundamental-group.md)
and [semilocal simple connectivity](sum-semilocally-simply-connected.md).

Collapsing $X\setminus H$ to a fixed point of $H$ gives a continuous
retraction onto $H$. Inclusion thus induces a split injection on
homology, preserving both the
[nonzero first homology](../spaces/homogeneous-star-extension/trivial-first-homology.md)
and the [torsion in homology](../spaces/homogeneous-star-extension/torsion-free-homology.md)
of $H$. See the sum theorems for [first homology](sum-trivial-first-homology.md)
and [torsion in homology](sum-torsion-free-homology.md).

*Quasicomponents and compact sets.* Take the space $F$ of
[two limits of hyperconnected blocks](../spaces/few-maps-limits/index.md).
It has a [disconnected quasicomponent](../spaces/few-maps-limits/connected-quasicomponents.md)
and is [not cozero complemented](../spaces/few-maps-limits/cozero-complemented.md).
Both failures pass to $X$ by the sum rules for
[quasicomponents](sum-connected-quasicomponents.md) and
[cozero complementation](sum-cozero-complemented.md).

The space $F$ consists of countably many countable blocks and one
extra point. It is [$T_1$](../spaces/few-maps-limits/t1.md) and has
[no injective convergent sequence](../spaces/few-maps-limits/has-nontrivial-convergent-sequence.md).
Thus [every compact subset is finite](compact-sets-countable-not-has-nontrivial-convergent-sequence-implies-anticompact.md).
If $F$ were a $k_1$-space it would be
[discrete](k1-space-anticompact-t1-implies-discrete.md), forcing
every quasicomponent to be a singleton. Hence $X$ is
[not a $k_1$-space](sum-k1-space.md) and so
[not a $k_2$-space](k2-space-implies-k1-space.md).

*Covering properties.* Let $D$ be the
[uncountable discrete space](../spaces/discrete-reals/index.md).
It is closed and discrete in $X$, and its singletons form an uncountable
family of disjoint open sets. Adding $X\setminus D$ gives an open cover
in which every subfamily with dense union must contain all the
singletons of $D$.

Finally $D$ is discrete and $C$ is
[Hausdorff](../spaces/cantor-cube-continuum/t2.md).
The [extension theorem](uniquely-homogeneous-extension.md) gives $T_1$
for $H$, since it starts with the sum of four Hausdorff spaces,
[$\beta\mathbb N$](../spaces/stone-cech-naturals/t2.md), the
[Hawaiian earring](../spaces/hawaiian-earring/metrizable.md), the
[integer-punctured plane](../spaces/integer-punctured-plane/index.md)
and the [real projective plane](../spaces/real-projective-plane/metrizable.md).
Thus all four summands are $T_1$, and
[so is their sum](sum-t1.md). $\blacksquare$
