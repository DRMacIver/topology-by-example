---
name: Every one-point space has an isolated point
kind: implication
hypotheses: [subsingleton]
conditions: [nonempty]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.PolishSpaces.nonempty_subsingleton_hasIsolatedPoint
---
## Statement

Every nonempty space with [at most one point](../properties/subsingleton.md)
[has an isolated point](../properties/has-isolated-point.md).

## Proof

If $X = \{x_0\}$ has a unique point, then $\{x_0\} = X$ is open, so $x_0$ is an isolated point.
$\blacksquare$
