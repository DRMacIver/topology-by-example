---
name: Finite-range functions with principal evaluations
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BingFunctions.Space ℝ
  module: TopologyByExample.Spaces.BingFunctionsProfile
forms:
  subject: the space of finite-range functions with principal evaluations
---
## Definition

For a set $A$, let $X_A$ consist of all functions
$x:\mathcal P(A)\to\mathbb R$ with finite range. For $a\in A$
write $e_a(S)=1$ if $a\in S$ and $e_a(S)=0$ otherwise. Put
$D_A=\{e_a:a\in A\}$. These are the **principal evaluations**.

Use pointwise convergence at each $e_a$ and uniform convergence
elsewhere. Thus neighbourhoods of $e_a$ contain tubes given by
$|x(S)-e_a(S)|<\varepsilon$ on finitely many coordinates $S$.
At a point outside $D_A$ use balls for the supremum norm.
The space considered here is $X_{\mathbb R}$.

## Description

The principal evaluations form a [closed](../../theorems/finite-range-closed.md)
[discrete](../../theorems/finite-range-discrete.md) copy of the
label set, as in [Bing’s Example G](../bing-example-g/index.md).
Open sets around them cannot be chosen
[pairwise disjoint](collectionwise-hausdorff.md), yet the space is
[shrinking](shrinking.md).

It is [locally contractible](locally-contractible.md) and
[weakly contractible](weakly-contractible.md), but
[not contractible](contractible.md). The obstruction is visible
on the principal evaluations. A deformation of the identity can
[move only countably many](../../theorems/finite-range-motion.md),
whereas a [homeomorphism](homeomorphism-fixed-point-property.md)
can move every point.
