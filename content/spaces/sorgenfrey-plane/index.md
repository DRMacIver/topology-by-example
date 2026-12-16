---
name: Sorgenfrey plane
aliases: [Sorgenfrey's half-open square topology]
cross_ids:
  steen-seebach: [84]
  pi-base: S000076
construction:
  operator: product
  args: [sorgenfrey-line, sorgenfrey-line]
lean:
  type: TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine
  module: TopologyByExample.Spaces.RealAndMetric.Bundle06
forms:
  subject: the Sorgenfrey plane
---
## Definition

The **Sorgenfrey plane** is the product $\mathbb{S} \times \mathbb{S}$ of two
copies of the [Sorgenfrey line](../sorgenfrey-line/index.md). The half-open
squares $[a, b) \times [c, d)$, with $a < b$ and $c < d$, form a base.

## Description

The plane is the standard example of a product of two Lindelöf spaces that is
not Lindelöf. The line is [Lindelöf](../sorgenfrey-line/lindelof.md), while the
plane [does not have countable extent](../../theorems/closed-discrete-continuum-implies-not-countable-extent.md) and so is not
Lindelöf, since
[Lindelöf spaces have countable extent](../../theorems/lindelof-implies-countable-extent.md).
Explicitly, each antidiagonal $\{(x, y) : x + y = c\}$ is an uncountable closed
discrete set.

The plane is first countable, separable and Hausdorff, since the line has each
of these properties and each passes to products:
[a product of two first countable spaces is first countable](../../theorems/product-first-countable.md),
[a product of two separable spaces is separable](../../theorems/product-separable.md),
and [a product of two nonempty Hausdorff spaces is Hausdorff](../../theorems/product-t2.md).
(A countable dense set is $\mathbb{Q} \times \mathbb{Q}$.) Being not Lindelöf,
the plane is not second countable, since
[second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md).
It is not metrizable either: it is separable, and
[separable metrizable spaces are second countable](../../theorems/separable-metrizable-implies-second-countable.md).
