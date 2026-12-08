---
name: Every one-point space has the fixed-point property
kind: implication
hypotheses: [subsingleton]
conditions: [nonempty]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.PolishSpaces.nonempty_subsingleton_fixedPointProperty
---
## Statement

Every nonempty space with [at most one point](../properties/subsingleton.md) has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

If $X = \{x_0\}$ has a unique point, then every function $f : X \to X$ satisfies $f(x_0) = x_0$.
$\blacksquare$
