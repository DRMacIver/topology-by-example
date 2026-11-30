---
name: Weakly locally compact regular spaces are Baire spaces
kind: implication
hypotheses: [regular, weakly-locally-compact]
conclusion: baire
status: lean
lean: TopologyByExample.baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace
cross_ids:
  pi-base: [T000136]
---
## Statement

Every [regular](../properties/regular.md)
[weakly locally compact](../properties/weakly-locally-compact.md) space is a
[Baire space](../properties/baire.md): the intersection of a sequence of dense
open sets is dense.

## Proof

Let $X$ be regular and weakly locally compact, let $G_0, G_1, \dots$ be dense
open sets, and let $V$ be a nonempty open set. We show that $V$ meets
$\bigcap_n G_n$.

Choose $x \in V$. Since
[weakly locally compact regular spaces are locally compact](regular-weakly-locally-compact-implies-locally-compact.md),
$x$ has a compact neighbourhood $K \subseteq V$. Let
$V_0 = \operatorname{int} K$, a nonempty open set. Given a nonempty open set
$V_n$, the set $V_n \cap G_n$ is open, and nonempty since $G_n$ is dense. Choose
a point $y$ of it. By [regularity](../properties/regular.md), in its equivalent
form, the neighbourhood $V_n \cap G_n$ of $y$ contains a closed neighbourhood
$C$ of $y$. Let $V_{n+1} = \operatorname{int} C$, a nonempty open set with
$\overline{V_{n+1}} \subseteq C \subseteq V_n \cap G_n$.

The sets $\overline{V_1} \supseteq \overline{V_2} \supseteq \cdots$ are
nonempty, closed and contained in $V_0 \subseteq K$, so they are compact. A
decreasing sequence of nonempty compact closed sets has nonempty intersection:
otherwise their complements would be an open cover of the compact set
$\overline{V_1}$ with no finite subcover. So some point $p$ lies in every
$\overline{V_{n+1}}$. Then $p \in \overline{V_1} \subseteq V_0 \subseteq V$, and
$p \in \overline{V_{n+1}} \subseteq G_n$ for every $n$. $\blacksquare$
