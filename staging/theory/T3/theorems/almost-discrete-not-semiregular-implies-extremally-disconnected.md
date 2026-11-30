---
name: Almost discrete spaces that are not semiregular are extremally disconnected
kind: implication
hypotheses: [almost-discrete, ~semiregular]
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.extremallyDisconnected_of_almostDiscreteSpace_of_not_semiregularSpace
cross_ids:
  pi-base: [T000671]
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space that is not
[semiregular](../properties/semiregular.md) is
[extremally disconnected](../properties/extremally-disconnected.md).

## Proof

Let $X$ be almost discrete, with $p$ its only point that is not isolated. Two
facts are used throughout.

- A set $S$ is open as soon as $S$ is a neighbourhood of $p$ or $p \notin S$: every
  other point of $S$ is isolated.
- For every $S \subseteq X$, $\overline{S} \subseteq S \cup \{p\}$: a point
  $y \ne p$ outside $S$ has the open neighbourhood $\{y\}$ disjoint from $S$.

We prove the contrapositive: if some open set $U$ has a closure that is not open,
then $X$ is semiregular, that is, the regular open sets (open sets $W$ with
$\operatorname{int} \overline{W} = W$) form a base. Let $u$ be open and $a \in u$.

*Case $a = p$.* Then $\overline{u} \subseteq u \cup \{p\} = u$, so $u$ is closed
and $\operatorname{int} \overline{u} = u$: $u$ itself is a regular open set
containing $a$.

*Case $a \ne p$.* We show that $\{a\}$ is regular open. Since $\{a\}$ is open,
$\{a\} \subseteq \operatorname{int} \overline{\{a\}} \subseteq \{a, p\}$. Suppose,
for a contradiction, that $p \in W = \operatorname{int} \overline{\{a\}}$, an open
set contained in $\{a, p\}$. We show that $\overline{U}$ is open, contrary to the
choice of $U$. By the first fact it suffices that $\overline{U}$ is a neighbourhood
of $p$ when $p \in \overline{U}$. In that case the neighbourhood $W$ of $p$ meets
$U$, in $p$ or in $a$. If $p \in U$, then $U \subseteq \overline{U}$ is a
neighbourhood of $p$. If $a \in U$, then $W \subseteq \{a, p\} \subseteq \overline{U}$,
so $\overline{U}$ is a neighbourhood of $p$. So $p \notin W$, and
$\operatorname{int} \overline{\{a\}} = \{a\}$.

In both cases $a$ lies in a regular open set contained in $u$, so $X$ is
semiregular. $\blacksquare$
