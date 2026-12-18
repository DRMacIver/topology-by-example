---
name: One-point compactification preserves extremal disconnectedness for compact spaces
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.compact, ~arg1.extremally-disconnected, result.extremally-disconnected]
status: lean
lean: TopologyByExample.extremallyDisconnected_onePoint_of_compact
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of a [compact](../properties/compact.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space is extremally disconnected.

## Proof

Since $X$ is compact, the added point is isolated. For an open set
$U$ in the compactification, the trace of its closure on $X$ is the
closure of $U\cap X$ in $X$, since $X$ is open. This trace is open
by extremal disconnectedness of $X$. Adding the isolated point if
necessary leaves it open. $\blacksquare$
