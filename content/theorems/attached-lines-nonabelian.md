---
name: "Noncommuting symmetries after attaching lines"
kind: transfer
operator: attached-lines
clauses:
  - [~result.abelian-homeomorphism-group]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.AttachedLines.not_abelian
---
## Statement

If $X$ is nonempty, the [homeomorphism group](../properties/abelian-homeomorphism-group.md)
of $L(X)$ with [attached lines](../operators/attached-lines.md) is nonabelian.

## Proof

On every line use the same reflection $t\mapsto-t$ and the same
stretch $t\mapsto\max(t,2t)$. Each is a homeomorphism of the line
fixing its origin. Thus both maps and their inverses are continuous
on every line and on the zero section. In the two orders the composites
send height one to $-1$ and $-2$. $\blacksquare$
