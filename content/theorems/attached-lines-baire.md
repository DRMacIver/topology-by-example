---
name: "A space with attached lines is Baire"
kind: transfer
operator: attached-lines
clauses:
  - [result.baire]
status: lean
lean: TopologyByExample.AttachedLines.baireSpace
---
## Statement

For every $X$ the space $L(X)$ with [attached lines](../operators/attached-lines.md)
is [Baire](../properties/baire.md).

## Proof

Every dense open set has dense open trace on each line, since each
nonempty open interval in the line contains a nonempty open interval
away from zero, open also in $L(X)$. Thus a countable intersection
of dense open sets has dense trace on each line by the Baire theorem
for the real line. Every nonempty open set meets a line in a nonempty
open set, giving density in $L(X)$. $\blacksquare$
