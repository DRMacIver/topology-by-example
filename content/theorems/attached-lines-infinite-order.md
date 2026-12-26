---
name: "A homeomorphism of infinite order on the attached lines"
kind: transfer
operator: attached-lines
clauses:
  - [~result.torsion-homeomorphism-group]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.AttachedLines.not_torsion
---
## Statement

If $X$ is nonempty, $L(X)$ with [attached lines](../operators/attached-lines.md)
fails to have a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).

## Proof

The [stretch on positive half-lines](attached-lines-nonabelian.md)
carries a point of height one to a point of height $2^n$ after
$n$ iterations. Thus no positive power is the identity. $\blacksquare$
