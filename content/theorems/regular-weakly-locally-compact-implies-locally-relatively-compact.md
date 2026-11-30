---
name: Weakly locally compact regular spaces are locally relatively compact
kind: implication
hypotheses: [regular, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace
cross_ids:
  pi-base: [T000224]
---
## Statement

Every [regular](../properties/regular.md)
[weakly locally compact](../properties/weakly-locally-compact.md) space is
[locally relatively compact](../properties/locally-relatively-compact.md): every
point lies in an open set with compact closure.

## Proof

Let $X$ be regular and weakly locally compact, and let $x \in X$. Choose a
compact set $K$ and an open set $W$ with $x \in W \subseteq K$. By
[regularity](../properties/regular.md), in its equivalent form, the
neighbourhood $W$ of $x$ contains a closed neighbourhood $C$ of $x$. Let
$U = \operatorname{int} C$, an open set containing $x$. Then
$\overline{U} \subseteq C \subseteq W \subseteq K$, since $C$ is closed. So
$\overline{U}$ is a closed subset of the compact set $K$, and hence compact.
$\blacksquare$
