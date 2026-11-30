---
name: Weakly locally compact regular spaces are locally compact
kind: implication
hypotheses: [regular, weakly-locally-compact]
conclusion: locally-compact
status: lean
lean: TopologyByExample.locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace
cross_ids:
  pi-base: [T000246]
---
## Statement

Every [regular](../properties/regular.md)
[weakly locally compact](../properties/weakly-locally-compact.md) space is
[locally compact](../properties/locally-compact.md): every point has a
neighbourhood base of compact sets.

## Proof

Let $X$ be regular and weakly locally compact, let $x \in X$ and let $N$ be a
neighbourhood of $x$. We find a compact neighbourhood of $x$ contained in $N$.
Choose a compact set $K$ and an open set $W$ with $x \in W \subseteq K$. The set
$W \cap \operatorname{int} N$ is a neighbourhood of $x$, so by
[regularity](../properties/regular.md), in its equivalent form, it contains a
closed neighbourhood $C$ of $x$. Then $C \subseteq K$, so $C$ is a closed subset
of the compact set $K$ and hence compact, and $C \subseteq N$. $\blacksquare$
