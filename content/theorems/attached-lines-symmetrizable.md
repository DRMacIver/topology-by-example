---
name: Attaching lines preserves and reflects symmetrizability
kind: transfer
operator: attached-lines
rule: iff-all
property: symmetrizable
status: lean
lean: TopologyByExample.AttachedLines.symmetrizable_iff
---
## Statement

The space with [attached lines](../operators/attached-lines.md) $L(X)$
is [symmetrizable](../properties/symmetrizable.md) if and only if $X$ is.

## Proof

When $X$ is symmetrizable, the zero section and the lines form a
[point-finite cover testing openness](symmetrizable-point-finite-cover.md)
by symmetrizable spaces. For the converse, the
[zero section](attached-lines-zero-section.md) is closed. A symmetric
distance testing openness restricts to one on a closed subspace.
Indeed, a set passing the ball test there can be enlarged by the
open complement to pass the test everywhere. $\blacksquare$
