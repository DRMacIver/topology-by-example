---
name: Scattered spaces are strongly Choquet
kind: implication
hypotheses: [scattered]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.StronglyChoquetSpace.of_scattered
---
## Statement

Every [scattered](../properties/scattered.md) space is [strongly Choquet](../properties/strongly-choquet.md).

## Proof

Assign each point its Cantor–Bendixson rank, the first stage of the
successive removal of isolated points at which it is isolated. Every
point has such a rank, since the process eventually stabilises and
no nonempty subspace can then remain.

Respond to a marked point $x$ by shrinking its neighbourhood so that
all other points in it have strictly smaller rank. This is possible
by isolation at its rank. Each change of marked point now strictly
decreases an ordinal. The marks are eventually constant and their
eventual value belongs to every set played. $\blacksquare$
