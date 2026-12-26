---
name: "A closed discrete section of the attached lines"
kind: general
concerns:
  operators: [attached-lines]
  properties: [countable-extent, closed-discrete-continuum]
status: lean
lean: TopologyByExample.AttachedLines.largeClosedDiscrete
---
## Statement

For every space $X$ the space $L(X)$ with
[attached lines](../operators/attached-lines.md) has a closed discrete
subspace of cardinality $|X|$.

## Proof

Take the points of height one. Every subset has empty trace on the
zero section and at most one point on each real line. Thus each such
subset is closed. Projection is a bijection of the section onto $X$. $\blacksquare$
