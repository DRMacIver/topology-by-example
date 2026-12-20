---
name: Hereditary compactness detected by a cofinite point
kind: general
concerns:
  properties: [coherent, compact, t1]
status: lean
lean: TopologyByExample.CofinitePoint.coherent_iff_compact_subsets
---
## Statement

For a [$T_1$](../properties/t1.md) space $X$, the
[cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[coherent](../properties/coherent.md) if and only if every subset of
every compact subspace of $X$ is compact.

## Proof

Write $p$ for the added point. Every subset containing $p$ is compact,
since a single open set through $p$ leaves at most finitely many points
uncovered. The [extension is $T_1$](cofinite-point-t1.md), so every
subset is saturated.

*Necessity.* Given $S\subseteq K\subseteq X$ with $K$ compact, write
$$
 S=K\cap (S\cup\{p\}).
$$
Both sets on the right are compact in the extension. Coherence makes
$S$ compact there, hence also in the subspace $X$.

*Sufficiency.* Let $K,L$ be compact subsets of the extension. If both
contain $p$, so does their intersection, which is therefore compact.
Otherwise one of them is a compact subset of $X$, and its intersection
with the other is compact by hypothesis. This direction works without
any separation assumption. $\blacksquare$
