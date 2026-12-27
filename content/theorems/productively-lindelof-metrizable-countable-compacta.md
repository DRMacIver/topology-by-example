---
name: Countability by productive Lindelöfness
kind: implication
hypotheses: [metrizable, productively-lindelof, compact-sets-countable]
conclusion: countable
status: lean
lean: TopologyByExample.ProductivelyLindelof.countable_of_compactSetsCountable
---
## Statement

A [productively Lindelöf](../properties/productively-lindelof.md) [metrizable](../properties/metrizable.md) space with [only countable compact subsets](../properties/compact-sets-countable.md) is [countable](../properties/countable.md).

## Proof

The space is Lindelöf, hence separable and second countable.
Embed it in the Hilbert cube $[0,1]^{\mathbb N}$, for instance by taking
distances bounded by $1$ to a countable dense set. Its image is
[productively Lindelöf](productively-lindelof-continuous-images.md).
The complement is second countable and hence Lindelöf. Each subset
of the image closed in the cube is compact, so countable. Apply the
[Michael modification test](productively-lindelof-michael-test.md). $\blacksquare$
