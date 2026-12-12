---
name: An Alexandroff duplicate is T₁ iff the space is
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.AlexandroffDuplicate.t1Space_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[T₁](../properties/t1.md) if and only if $X$ is T₁.

## Proof

The inner copy is a closed subspace homeomorphic to $X$. Thus its
singletons are closed in $D(X)$ exactly when they are closed in $X$.
The outer singletons are always closed. $\blacksquare$
