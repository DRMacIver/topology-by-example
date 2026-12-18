---
name: Pseudocompactness of a cofinite row extension
kind: transfer
operator: cofinite-row
conditions: [arg1.nonempty]
clauses:
  - [result.pseudocompact]
status: lean
lean: TopologyByExample.CofiniteRow.pseudocompact
---
## Statement

The [cofinite row extension](../operators/cofinite-row.md) of a nonempty
space is pseudocompact.

## Proof

Let $f$ be a continuous real-valued function on the extension.
For every $x\in X$, the sequence $(f(d_n))$ converges to $f(x)$.
Since $X$ is nonempty and limits in $\mathbb R$ are unique,
the range of $f$ consists of the terms of a convergent sequence
and its limit. In particular it is bounded. $\blacksquare$
