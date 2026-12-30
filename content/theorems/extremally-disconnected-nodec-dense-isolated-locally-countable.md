---
name: Countably tight extremally disconnected nodec spaces with dense isolated points are locally countable
kind: implication
hypotheses: [countable-tightness, extremally-disconnected, dense-isolated-points, nodec]
conclusion: locally-countable
status: lean
lean: TopologyByExample.ExtremalFan.small
---
## Statement

Suppose $X$ is [extremally disconnected](../properties/extremally-disconnected.md)
and [nodec](../properties/nodec.md), with
[dense isolated points](../properties/dense-isolated-points.md)
and [countable tightness](../properties/countable-tightness.md).
Then $X$ is [locally countable](../properties/locally-countable.md).

## Proof

Let $I$ be the set of isolated points. Each $x$ lies in the closure
of some countable $A\subseteq I$. Since $A$ is open, $\overline A$ is
open too. It contains no isolated point outside $A$.

The complement of $I$ is closed nowhere dense, so each subset of it
is closed by the nodec hypothesis. Remove all nonisolated points
other than $x$ from $\overline A$. What remains is an open
neighbourhood of $x$ contained in $A\cup\{x\}$. $\blacksquare$
