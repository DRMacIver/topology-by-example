---
name: A basis of size at most the continuum bounds the number of $G_\delta$ points
kind: implication
hypotheses: [weight-at-most-c, gdelta-points]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SmallNetworks.weight
---
## Statement

If $X$ has [weight at most the continuum](../properties/weight-at-most-c.md)
and [$G_\delta$ points](../properties/gdelta-points.md), its
[cardinality is at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Fix a basis $\mathcal B$ of size at most $\mathfrak c$. For each $x$,
write $\{x\}$ as the intersection of a sequence of open sets. Inside each
of these sets choose a basis member containing $x$. The chosen sequence
determines $x$ by intersection, and there are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ such sequences. $\blacksquare$
