---
name: No injective convergent sequence in a submaximal space of finite cellularity
kind: implication
hypotheses: [countably-many-regular-open-sets, submaximal]
conclusion: ~has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.SubmaximalSpace.no_sequence
---
## Statement

A [submaximal](../properties/submaximal.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
has no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Suppose an injective sequence converges to $x$. Remove $x$ from
the range and partition the remaining points into countably many
infinite sets. Each set has $x$ in its closure but omits $x$, so
it is not closed.

In a submaximal space every set with empty interior is closed,
since its complement is dense and hence open. Thus the sets of
the partition have pairwise disjoint nonempty interiors, contrary
to [finite cellularity](finite-regular-open-algebra.md). $\blacksquare$
