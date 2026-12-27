---
name: Clopen separation in projectively Rothberger spaces
kind: implication
hypotheses: [projectively-rothberger]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.ProjectivelyRothberger.stronglyZeroDimensional
---
## Statement

Every [projectively Rothberger](../properties/projectively-rothberger.md)
space is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

The range of any continuous real-valued function on the space is
Rothberger. By the [interval covering argument](rothberger-implies-strongly-zero-dimensional.md)
it omits a point of $[0,5]$. This [gives clopen separators](strongly-zero-dimensional-from-interval-omission.md)
for any two disjoint zero sets. $\blacksquare$
