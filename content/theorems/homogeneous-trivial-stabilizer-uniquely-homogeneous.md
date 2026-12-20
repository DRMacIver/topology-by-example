---
name: A trivial stabilizer in a homogeneous space gives unique homogeneity
kind: implication
hypotheses: [homogeneous, ~nontrivial-point-stabilizers]
conclusion: uniquely-homogeneous
status: lean
lean: TopologyByExample.PointStabilizers.unique_of_homogeneous
---
## Statement

If a [homogeneous](../properties/homogeneous.md) space has a point
with [trivial stabilizer](../properties/nontrivial-point-stabilizers.md),
then it is [uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

Let $x$ have trivial stabilizer. For any point $y$, choose a homeomorphism
$g$ taking $x$ to $y$. If $h$ fixes $y$, then $g^{-1}hg$ fixes $x$,
so $h$ is the identity. For each $z$ there is a homeomorphism taking
$y$ to $z$ by homogeneity. If $a$ and $b$ both do so, $b^{-1}a$ fixes
$y$ and hence $a=b$. $\blacksquare$
