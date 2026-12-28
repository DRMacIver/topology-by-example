---
name: Monotone normality of duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
rule: iff-all
property: monotonically-normal
status: lean
lean: TopologyByExample.UncountableDuplicate.monotoneNormal_iff
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ is [monotonically normal](../properties/monotonically-normal.md)
if and only if $X$ is.

## Proof

If $X$ is monotonically normal, it is T₁. So is the duplicate,
being a subspace of the product of $X$ and a Hausdorff space.
The projection onto the original copy is a retraction and all
leaves are isolated.
The [retraction criterion](monotonically-normal-retract-isolated-complement.md)
gives monotone normality.

Conversely, a monotone normality operator restricts to any subspace.
For each relatively open set choose an ambient open set with that
trace, apply the operator there and take the trace of its value.
Cross membership is preserved. Apply this to the copy of $X$. $\blacksquare$
