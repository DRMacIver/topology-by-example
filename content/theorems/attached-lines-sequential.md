---
name: "Sequentiality after attaching lines"
kind: transfer
operator: attached-lines
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.AttachedLines.sequentialSpace_iff
---
## Statement

The space $L(X)$ with [attached lines](../operators/attached-lines.md)
is [sequential](../properties/sequential.md) if and only if $X$ is.

## Proof

*If $X$ is sequential.* Let $F$ be sequentially closed in $L(X)$.
The preimages of $F$ on $X$ and on each attached line are
sequentially closed by continuity. Each is therefore closed.
These are precisely the trace conditions for $F$ to be closed.

*If $L(X)$ is sequential.* Projection onto the base is a continuous quotient map
since it has the continuous zero section as a right inverse.
A quotient of a sequential space is sequential. $\blacksquare$
