---
name: 'Compact sets meeting infinitely many terms of an open sequence'
kind: general
concerns:
  properties: [feebly-compact, weakly-locally-compact]
status: lean
lean: TopologyByExample.FeeblyCompactSpace.frequently_compact
---
## Statement

Let $X$ be [feebly compact](../properties/feebly-compact.md)
and [weakly locally compact](../properties/weakly-locally-compact.md).
Given a sequence $(U_n)$ of nonempty open sets in $X$ and an infinite
$S\subseteq\mathbb N$, there is a compact set meeting $U_n$ for
infinitely many $n\in S$.

## Proof

Enumerate the terms with indices in $S$ without repeating indices.
By feeble compactness some point has every neighbourhood meeting
infinitely many of these terms. Take a compact neighbourhood of that point. $\blacksquare$
