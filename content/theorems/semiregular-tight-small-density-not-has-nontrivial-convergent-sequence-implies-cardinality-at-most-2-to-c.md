---
name: Counting by closures in semiregular spaces with no nontrivial convergent sequence
kind: implication
hypotheses: [semiregular, countable-tightness, density-at-most-c, ~has-nontrivial-convergent-sequence]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.DenseClosureCodes.sequence
---
## Statement

A [semiregular](../properties/semiregular.md) space with
[countable tightness](../properties/countable-tightness.md),
[density at most the continuum](../properties/density-at-most-c.md) and
[no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Choose a dense set $D$ of size at most $\mathfrak c$. Record at each
point the sequences in $D$ whose ranges have the point in their closure.
As in the [semi-Hausdorff bound](semi-hausdorff-countable-tightness-small-density-implies-cardinality-at-most-2-to-c.md),
there are at most $2^{\mathfrak c}$ records, and countable tightness
ensures that each determines membership in all regular open sets.
These sets form a basis by semiregularity, so points with the same record
belong to one class of topologically indistinguishable points.

An injective sequence within one class converges to every point of
that class. Consequently each class is finite.

Each record therefore accounts for at most countably many points,
giving the claimed bound. $\blacksquare$
