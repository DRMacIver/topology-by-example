---
name: A factor already has the pseudo-arc as retract
status: lean
lean: TopologyByExample.PseudoArcConstruction.retract_factor
---
## Statement

Suppose $s:P\to\prod Y_i$ embeds the pseudo-arc as a retract of a
product of compact connected spaces. Some coordinate $s_i:P\to Y_i$
has a continuous left inverse.

## Proof

Let $r$ be a continuous left inverse for $s$. Take the
[determining coordinate](sections-of-product-retractions.md) of
$r$ and $s$. Keep all other coordinates fixed at those of $s(p)$
for some $p\in P$. The restriction of $r$ to this copy of $Y_i$
is the required left inverse. $\blacksquare$
