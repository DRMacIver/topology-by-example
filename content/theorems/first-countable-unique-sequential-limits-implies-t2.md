---
name: First countable spaces with unique sequential limits are Hausdorff
kind: implication
hypotheses: [first-countable, unique-sequential-limits]
conclusion: t2
status: lean
lean: TopologyByExample.t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace
---
## Statement

Every [first countable](../properties/first-countable.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md) is
[Hausdorff](../properties/t2.md).

## Proof

Let $X$ be first countable with unique sequential limits, and let $x, y \in X$
be distinct points. Suppose for a contradiction that every neighbourhood of $x$
meets every neighbourhood of $y$. Because $X$ is first countable, the
intersection of the neighbourhood filters of $x$ and $y$ is countably generated
and proper, so there is a sequence $(z_n)_{n \in \mathbb{N}}$ converging to both
$x$ and $y$. By uniqueness of sequential limits, $x = y$, a contradiction.
$\blacksquare$
