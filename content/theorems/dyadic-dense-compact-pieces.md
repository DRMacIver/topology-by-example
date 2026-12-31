---
name: 'Countable subsets of a dense part of a dyadic compactum'
kind: general
concerns:
  properties: [dyadic, compact, second-countable, t2]
status: lean
lean: TopologyByExample.Alpha.LargeTower.pieces
---
## Statement

Let $K$ be a nonempty [dyadic compactum](../properties/dyadic.md)
and $p:K\to Y$ a continuous map into a [Hausdorff](../properties/t2.md)
space. There is a dense $D\subseteq K$ such that every countable
subset of $p(D)$ lies in a [compact](../properties/compact.md)
[second countable](../properties/second-countable.md) subspace
of $p(D)$.

## Proof

Write $q:2^I\to K$ for a continuous surjection. Take $D$ to be the
image of the countably supported points, those with a one at only
countably many coordinates. Such points meet every basic cylinder,
so $D$ is dense.

Lift any countable subset of $p(D)$ along $p\circ q$ to countably
supported points. Their supports have countable union $J$.
The subcube vanishing off $J$ is compact and second countable.
Its image under $p\circ q$ lies in $p(D)$ and contains the given
subset. This image is again compact and second countable. Indeed,
for any open neighbourhood in the image, cover the compact fibre by
a finite union of basic open sets inside its inverse image. The
complements of the images of the complementary closed sets give
a countable base. $\blacksquare$
