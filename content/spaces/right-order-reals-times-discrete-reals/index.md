---
name: Right order reals times the discrete reals
aliases: [sum of continuum many right order topologies on the reals, sum of continuum many right ray topologies]
cross_ids:
  pi-base: S000082
construction:
  operator: product
  args: [right-order-reals, discrete-reals]
lean:
  type: Topology.WithUpper ℝ × WithDiscreteTopology ℝ
  module: TopologyByExample.Spaces.General.Bundle15
forms:
  subject: the product of the right order reals and the discrete reals
---
## Definition

Let $R$ be the real line with the
[right order topology](../right-order-reals/index.md), whose open sets are $\emptyset$,
$\mathbb{R}$ and the rays $(a, \infty)$, and let $D$ be an
[uncountable discrete space](../discrete-reals/index.md), for instance the real line with the
discrete topology. The space is the product $R \times D$. Each layer $R \times \{d\}$ is open and closed and is a
copy of $R$, so the space is the disjoint sum of uncountably many copies of $R$.

## Description

Within a layer nothing can be separated: any two nonempty open subsets of a layer meet. So the
space is [not T₁](../../theorems/product-t1.md), and it is
[not regular](../../theorems/product-regular.md) and
[not semiregular](../../theorems/product-with-discrete-second-factor-semiregular.md), but it is
[normal](../../theorems/product-with-discrete-second-factor-normal.md), and even
[completely normal](../../theorems/product-with-discrete-second-factor-completely-normal.md), and
[extremally disconnected](../../theorems/product-with-discrete-second-factor-extremally-disconnected.md).

Like $R$, the space is
[not countably paracompact](../../theorems/product-with-discrete-second-factor-countably-paracompact.md),
and with uncountably many disjoint open layers it is
[not separable](../../theorems/product-separable-second-factor.md). Yet every nonempty set has an
accumulation point, just below any of its points: the space is
[limit point compact](limit-point-compact.md). It is
[not countably compact](../../theorems/countably-compact-implies-countably-paracompact.md), so a
limit point compact space need not be countably compact when it is not T₁.
