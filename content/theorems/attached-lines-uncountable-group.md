---
name: "Uncountably many symmetries after attaching lines"
kind: transfer
operator: attached-lines
clauses:
  - [~result.countable-homeomorphism-group]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.AttachedLines.uncountable_group
---
## Statement

If $X$ is nonempty, $L(X)$ with [attached lines](../operators/attached-lines.md)
has an uncountable [homeomorphism group](../properties/countable-homeomorphism-group.md).

## Proof

For every $a>0$ multiply all line coordinates by $a$. Both this map
and the corresponding map for $1/a$ are continuous on the zero section
and on every line. These homeomorphisms take distinct values at a
fixed point of height one. $\blacksquare$
