---
name: Finite Cantor–Bendixson rank and closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: finite-cantor-bendixson-rank
status: lean
lean: TopologyByExample.ClosedExtension.rank_transfer
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ has [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) if and only if $X$ has finite Cantor–Bendixson rank.

## Proof

Taking a Cantor–Bendixson derivative removes the isolated points of the current subspace. A nonisolated point remains nonisolated on enlarging that subspace. Thus every derivative of $X$ is contained in the corresponding derivative of the extension, giving one implication.

Conversely the first derivative of the extension lies in $X$, since the added point is isolated. Hence if the $n$th derivative of $X$ is empty, the $(n+1)$st derivative of the extension is empty. $\blacksquare$
