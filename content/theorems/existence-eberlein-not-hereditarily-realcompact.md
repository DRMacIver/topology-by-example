---
name: An Eberlein compact space with a discrete subspace of measurable size
kind: general
concerns:
  properties: [eberlein-compact, hereditarily-realcompact, below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.exists_eberlein_not_hereditary
---
## Statement

If a measurable cardinal exists, there is an
[Eberlein compact](../properties/eberlein-compact.md) space that is not
[hereditarily realcompact](../properties/hereditarily-realcompact.md).

## Proof

Let $D$ be a discrete space of measurable cardinality. Its one-point
compactification is a [Fort space](../families/fort-spaces/index.md).
Map the added point to zero and each $d\in D$ to its coordinate unit
vector in $c_0(D)$ with the topology of pointwise convergence.
Each coordinate is the indicator of a clopen singleton. This gives a
continuous injection of a compact space into a Hausdorff space, hence
an embedding. But the subspace $D$ fails
[the necessary cardinal bound for realcompact discrete spaces](discrete-realcompact-implies-below-measurable.md).
$\blacksquare$
