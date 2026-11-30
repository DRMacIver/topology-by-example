---
name: Countably compact regular spaces are Baire spaces
kind: implication
hypotheses: [countably-compact, regular]
conclusion: baire
status: lean
lean: TopologyByExample.baireSpace_of_countablyCompactSpace_of_regularSpace
references:
  - {source: steen-seebach-2e, locator: "p. 25", note: "states that countably compact regular spaces are of second category"}
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[regular](../properties/regular.md) space is a
[Baire space](../properties/baire.md): the intersection of a sequence of dense
open sets is dense.

## Proof

Let $X$ be countably compact and regular, let $G_0, G_1, \dots$ be dense open
sets, and let $V$ be a nonempty open set. We show that $V$ meets
$\bigcap_n G_n$.

Let $V_0 = V$. Given a nonempty open set $V_n$, the set $V_n \cap G_n$ is open,
and nonempty since $G_n$ is dense. Choose a point $y$ of it. By
[regularity](../properties/regular.md), in its equivalent form, the
neighbourhood $V_n \cap G_n$ of $y$ contains a closed neighbourhood $C$ of $y$.
Let $V_{n+1} = \operatorname{int} C$, a nonempty open set with
$\overline{V_{n+1}} \subseteq C \subseteq V_n \cap G_n$.

The closed sets $\overline{V_1} \supseteq \overline{V_2} \supseteq \cdots$ are
nonempty and decreasing, so every finite subfamily has nonempty intersection.
By the characterisation of
[countable compactness](../properties/countably-compact.md) by closed sets,
some point $p$ lies in every $\overline{V_{n+1}}$. Then
$p \in \overline{V_1} \subseteq V_0 = V$, and
$p \in \overline{V_{n+1}} \subseteq G_n$ for every $n$. $\blacksquare$
