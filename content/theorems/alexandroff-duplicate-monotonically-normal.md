---
name: Monotone normality of Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: monotonically-normal
status: lean
lean: TopologyByExample.AlexandroffDuplicate.monotoneNormal_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
of $X$ is [monotonically normal](../properties/monotonically-normal.md)
if and only if $X$ is.

## Proof

If $X$ is monotonically normal, the duplicate is
[T₁](alexandroff-duplicate-t1.md). The projection retracts it onto
the inner copy, with all outer points isolated.
The [retraction criterion](monotonically-normal-retract-isolated-complement.md)
gives monotone normality.

Conversely, a monotone normality operator restricts to any subspace.
For each relatively open set choose an ambient open set with that
trace, apply the operator there and take the trace of its value.
Cross membership is preserved. Apply this to the copy of $X$. $\blacksquare$
