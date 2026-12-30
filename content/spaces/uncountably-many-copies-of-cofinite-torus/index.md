---
name: Uncountably many copies of the rational cofinite mapping torus
construction:
  operator: product
  args: [discrete-reals, cofinite-torus]
forms:
  subject: the uncountable sum of rational cofinite mapping tori
---
## Definition

Take the [product](../../operators/product.md) $D\times T$ of an
[uncountable discrete space](../discrete-reals/index.md) and the
[rational cofinite mapping torus](../cofinite-torus/index.md).
Equivalently, take a disjoint copy of $T$ for each point of $D$ and
declare each copy open.

## Description

The sum is [$T_1$](../../theorems/product-t1.md), [paracompact](../../theorems/product-with-discrete-first-factor-paracompact.md)
and [nowhere locally compact](../../theorems/product-nowhere-locally-compact-clauses.md).
It is [first countable](../../theorems/product-first-countable.md)
and therefore has [countable strong fan tightness](../../theorems/first-countable-implies-countable-strong-fan-tightness.md).

Every continuous real function is constant on each copy by
[strong connectedness](../cofinite-torus/strongly-connected.md).
Thus the cozero sets are exactly the unions of copies. These
are clopen, giving [basic disconnectedness](../../theorems/product-strongly-connected-cozero-separation.md)
and hence the [zero-set F-space property](../../theorems/basically-disconnected-implies-zero-set-f-space.md).

The singleton cover of $D$ has no countable subcover, so the
[projection onto $D$](../../theorems/product-lindelof-first-factor.md)
rules out Lindelöfness. The finite unions of copies form an
[$\omega$-cover](../../glossary/selection-principles-and-covers.md), and
countably many of them meet only countably many copies. Thus the sum
fails the [$\omega$-Menger property](../../properties/omega-menger.md).
