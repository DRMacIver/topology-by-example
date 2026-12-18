---
name: Limit point compact T₀ submetacompact spaces are compact
kind: implication
hypotheses: [t0, submetacompact, limit-point-compact]
conclusion: compact
status: lean
lean: TopologyByExample.compact_of_limitPointCompact_t0_submetacompact
---
## Statement

Every [limit point compact](../properties/limit-point-compact.md)
[T₀](../properties/t0.md) [submetacompact](../properties/submetacompact.md) space
is [compact](../properties/compact.md).

## Proof

Every point [specialises to a closed point](t0-submetacompact-nonempty-implies-has-closed-point.md).
Thus every nonempty closed set contains a closed point.

Suppose an open cover $(U_n)_{n\in\mathbb N}$ has no finite subcover. For each $n$
choose a closed point $y_n$ outside $\bigcup_{i<n}U_i$. Each $U_k$ contains only
finitely many terms, since $y_n\notin U_k$ whenever $n>k$. In particular, the range
of the sequence is infinite. Yet no $x\in X$ can be an accumulation point of this
range. Choose $k$ with $x\in U_k$ and remove from $U_k$ the finitely many distinct
$y_n$ in it other than $x$. This leaves an open neighbourhood of $x$.

This contradicts limit point compactness. Hence the space is countably compact,
and [countable compactness together with submetacompactness gives compactness](countably-compact-submetacompact-implies-compact.md).
$\blacksquare$
