---
name: A Cantor copy prevents Rothberger selection in an R₁ space
kind: implication
hypotheses: [r1, contains-cantor-set]
conclusion: ~rothberger
status: lean
lean: TopologyByExample.ContainsCantorSet.not_rothberger_of_r1
---
## Statement

An [R₁](../properties/r1.md) space containing a
[Cantor set](../properties/contains-cantor-set.md) cannot be
[Rothberger](../properties/rothberger.md).

## Proof

Let $q$ identify topologically indistinguishable points of the space.
The quotient is Hausdorff, since disjoint open neighbourhoods of
distinguishable points are unions of equivalence classes. Each open
set is the inverse image of an open set of the quotient. Hence $q$
restricts to an embedding on any T₀ subspace, in particular on the
given Cantor set.

The Rothberger property passes to the quotient by pulling back
each open cover along $q$, making the selections and taking their
images. But a [Hausdorff space containing a Cantor set cannot be
Rothberger](t2-cantor-not-rothberger.md). $\blacksquare$
