---
name: "Boolean direct sum with the radial topology and two isolated points"
aliases: []
construction:
  operator: sum
  args: [radial-boolean-sum, finite-discrete]
forms:
  subject: "the disjoint sum of the boolean direct sum with the radial topology and two isolated points"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [boolean direct sum with the radial topology](../radial-boolean-sum/index.md) and the [two-point discrete space](../finite-discrete/index.md).

## Description

The first summand is [hyperconnected](../../families/radial-boolean-sums/values/hyperconnected.md) and infinite, so it is the only component with more than one point, and every homeomorphism of the sum maps it onto itself. The summand with two points exchanges them, and the other summand has [a homeomorphism without fixed points](../../families/radial-boolean-sums/values/not-homeomorphism-fixed-point-property.md). Together they give a homeomorphism of the sum without fixed points. All homeomorphisms have [finite order](../../families/radial-boolean-sums/values/torsion-homeomorphism-group.md) on the first summand, and therefore on the sum.
