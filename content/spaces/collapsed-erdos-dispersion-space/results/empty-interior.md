---
name: The collapsed set has empty interior
status: lean
lean: TopologyByExample.CollapsedErdosInfinity.interior_collapsedSet
---
## Statement

The set $A$ has empty interior in $X$.

## Proof

The space $X$ is connected and has at least two points (as it has a [dispersion point](../../complete-erdos-dispersion-space/has-dispersion-point.md)) and is T₁ (being [completely metrizable](../../complete-erdos-dispersion-space/completely-metrizable.md)). Such a space has no isolated points: an open singleton would also be closed, splitting $X$ into two disjoint nonempty open sets. If $x$ belonged to the interior $\operatorname{int}(A)$, discreteness of $A$ would give an open neighbourhood $U$ of $x$ in $X$ with $U \cap A = \{x\}$, making $U \cap \operatorname{int}(A) = \{x\}$ open in $X$, a contradiction. Thus $A$ has empty interior in $X$. $\blacksquare$
