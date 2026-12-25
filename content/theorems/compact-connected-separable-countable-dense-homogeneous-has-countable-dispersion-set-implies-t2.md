---
name: Compact connected separable countable dense homogeneous spaces with a countable dispersion set are Hausdorff
kind: implication
hypotheses:
  - compact
  - connected
  - separable
  - countable-dense-homogeneous
  - has-countable-dispersion-set
conclusion: t2
status: lean
lean: TopologyByExample.t2Space_of_compact_preconnected_separable_cdh_countableDispersionSet
---
## Statement

Every [compact](../properties/compact.md), [connected](../properties/connected.md), [separable](../properties/separable.md), [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space with a [countable dispersion set](../properties/has-countable-dispersion-set.md) is [Hausdorff](../properties/t2.md).

## Proof

Suppose for a contradiction that $X$ is not Hausdorff. Then there exist distinct points $a \ne b$ in $X$ such that every open neighbourhood of $a$ meets every open neighbourhood of $b$. Because [compact connected separable countable dense homogeneous spaces are strongly $2$-homogeneous](compact-connected-separable-cdh-implies-strongly-2-homogeneous.md), $X$ is strongly $2$-homogeneous. Thus any two nonempty open sets $U, V \subseteq X$ intersect: pick $u \in U$ and $v \in V$; if $u = v$ we are done, and otherwise strong $2$-homogeneity provides an autohomeomorphism carrying $(a, b)$ to $(u, v)$, pulling $U$ and $V$ back to open neighbourhoods of $a$ and $b$ whose intersection is nonempty. That is, $X$ is hyperconnected.

First, $X$ must be uncountable: if $X$ were countable, then for any $c \in X$ the complement $X \setminus \{c\}$ would be countable and dense (if $\{c\}$ were not open, $X \setminus \{c\}$ would meet every nonempty open set). Countable dense homogeneity would carry $X$ onto $X \setminus \{c\}$, contradicting that every autohomeomorphism is surjective. Thus every singleton $\{c\}$ would be open, contradicting that $X$ is hyperconnected and contains $a \ne b$.

Let $D \subseteq X$ be a countable dispersion set, so $X \setminus D$ is totally disconnected. Because $X$ is uncountable and $D$ is countable, $X \setminus D$ has at least two points and therefore cannot be connected, so there exist open sets $U, V \subseteq X$ covering $X \setminus D$, each meeting $X \setminus D$, with $(U \cap V) \cap (X \setminus D) = \emptyset$. By hyperconnectedness, $W = U \cap V$ is a nonempty open set, and it satisfies $W \subseteq D$.

Consequently $W$ is countable, open, and (by hyperconnectedness) dense in $X$. For every $x \in X$, the set $W \cup \{x\}$ is also countable and dense, so countable dense homogeneity yields an autohomeomorphism mapping $W$ onto $W \cup \{x\}$, proving that $W \cup \{x\}$ is open. By compactness of $X$, finitely many sets $W \cup \{x_1\}, \dots, W \cup \{x_n\}$ cover $X$. Thus $X = W \cup \{x_1, \dots, x_n\}$ is countable, a contradiction. $\blacksquare$
