---
name: A countable dense open set invariant under all homeomorphisms
order: 1
status: lean
lean: TopologyByExample.SplitRows.crowded_invariant
---
## Statement

The union of the countable open subsets of $X\times G$ is countable,
dense, open and proper. Every homeomorphism carries it onto itself.

## Proof

Let $D$ be that union. It is open by definition, and every
homeomorphism permutes the countable open subsets, so it preserves $D$.

The space $X$ has [dense isolated points](../../arens-fort-tagged-pairs/dense-isolated-points.md).
For every such point $x$ the slice $\{x\}\times G$ is open and
countable. Their union is dense, hence so is $D$.

By [hereditary Lindelöfness](../../../theorems/product-hereditarily-lindelof-countable-network.md),
$D$ is covered by countably many countable open sets, so it is countable.
The whole product is uncountable, since $X$ has
[cardinality $\aleph_1$](../../arens-fort-tagged-pairs/cardinality-aleph-one.md)
and $G$ is nonempty. $\blacksquare$
