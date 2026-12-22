---
name: One-point compactification of the discrete double power set of the reals
construction:
  operator: one-point-compactification
  args: [discrete-supercontinuum]
lean:
  type: OnePoint TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum
  module: TopologyByExample.Theorems.SizeTwoGapResolutions
forms:
  subject: the one-point compactification of the discrete double power set of the reals
---
## Definition

Give $D=\mathcal P(\mathcal P(\mathbb R))$ the
[discrete topology](../discrete-supercontinuum/index.md).
Its [one-point compactification](../../operators/one-point-compactification.md)
is $D^*=D\cup\{\infty\}$. Every point of $D$ is isolated. The open
neighbourhoods of $\infty$ are the complements of finite subsets of $D$,
since [compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md).

## Description

The space is [compact](../../theorems/one-point-compactification-compact.md),
[Hausdorff](../../theorems/one-point-compactification-t2.md)
and [zero-dimensional](../../theorems/one-point-compactification-zero-dimensional-weakly-locally-compact.md).
Indeed, the isolated singletons and their cofinite complements generate
a clopen base. Its [cardinality exceeds $2^{\mathfrak c}$](../../theorems/one-point-compactification-cardinality-at-most-2-to-c.md).

It is [sequentially compact](../../theorems/one-point-compactification-first-countable-sequentially-compact.md).
If no term of a sequence occurs infinitely often, the sequence eventually
avoids every finite subset of $D$ and hence converges to $\infty$.
Yet $D^*$ is [not first countable](../../theorems/one-point-compactification-not-first-countable.md).
Countably many neighbourhoods of $\infty$ omit only countably many
points between them, so their intersection still contains points of $D$.

In the [closed extension of $D$](../closed-extension-discrete-supercontinuum/index.md)
the added point instead forms an open singleton.
