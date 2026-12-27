---
name: "A fixed-point-free map after attaching lines"
kind: transfer
operator: attached-lines
clauses:
  - [~result.fixed-point-property]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.AttachedLines.not_fixedPointProperty
---
## Statement

If $X$ is nonempty, $L(X)$ with [attached lines](../operators/attached-lines.md)
fails the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Fix $a\in X$. Send $(x,t)$ to $(a,t+1)$. Height is continuous, as
is inclusion of the line at $a$, so this map is continuous. It changes
every height. $\blacksquare$
