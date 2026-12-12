---
name: Limit point compactness of an Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.limit-point-compact, arg1.countably-compact]
  - [~arg1.countably-compact, result.limit-point-compact]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.limitPointCompact_iff
lean_proof: "⟨TopologyByExample.AlexandroffDuplicate.limitPointCompact_iff.mp, TopologyByExample.AlexandroffDuplicate.limitPointCompact_iff.mpr⟩"
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[limit point compact](../properties/limit-point-compact.md) if and only if $X$ is
[countably compact](../properties/countably-compact.md).

## Proof

If $X$ is countably compact, then so is
[its duplicate](alexandroff-duplicate-countably-compact.md), which is therefore limit
point compact.

Otherwise choose a sequence in $X$ with no cluster point. Its range $A$ is infinite
and every $x$ has an open neighbourhood $U$ meeting $A$ in a finite set $F$. Then
$B(U,F)$ misses $E=o[A]$. This makes $E$ a closed set of isolated points in $D(X)$.

No point of $E$ is an accumulation point of $E$, since each is isolated. No other
point is an accumulation point either, since $E$ is closed. Thus limit point
compactness fails. $\blacksquare$
