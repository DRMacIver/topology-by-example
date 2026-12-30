---
name: Bounding cardinality by the continuum one component at a time
kind: implication
hypotheses: [open-components, countable-extent, t2, first-countable, weakly-locally-compact]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.ChartShrinking.components_card
---
## Statement

Every [first-countable](../properties/first-countable.md)
[Hausdorff](../properties/t2.md) space with
[compact neighbourhoods](../properties/weakly-locally-compact.md),
[open components](../properties/open-components.md) and
[countable extent](../properties/countable-extent.md) has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

The components form an open partition, so
[there are at most countably many](countable-extent-t1-open-partitions.md).
Each component is closed and inherits first countability and compact
neighbourhoods. By the
[connected case](connected-first-countable-weakly-locally-compact-t2-cardinality.md),
each has cardinality at most $\mathfrak c$. Their union therefore also
has cardinality at most $\mathfrak c$. $\blacksquare$
