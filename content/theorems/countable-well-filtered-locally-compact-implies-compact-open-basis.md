---
name: Countable well-filtered locally compact spaces have a base of compact open sets
kind: implication
hypotheses: [countable, well-filtered, locally-compact]
conclusion: compact-open-basis
status: lean
lean: TopologyByExample.prespectralSpace_of_countable_of_wellFiltered_of_locallyCompact
---
## Statement

Every [countable](../properties/countable.md), [well-filtered](../properties/well-filtered.md), [locally compact](../properties/locally-compact.md) space has a [base of compact open sets](../properties/compact-open-basis.md).

## Proof

Let $x \in U$ with $U$ open. Because $X$ is locally compact, whenever a compact set $K$ is contained in an open set $W$, there exist an open set $V$ and a compact saturated set $K'$ with $K \subseteq V \subseteq K' \subseteq W$. Iterating this interpolation along dyadic rationals in $[0, 1]$ yields open sets $V_q$ and compact saturated sets $K_q$ ($q = k / 2^n$) such that $x \in V_0$, $V_1 = U$, $V_q \subseteq K_q \subseteq U$ for $q < 1$, and $K_{q_1} \subseteq V_{q_2}$ whenever $q_1 < q_2$.

Define $f : X \to [0, 1]$ by $f(y) = \inf \{q : y \in V_q\}$. Because $X$ is countable, $(0, 1) \setminus f(X)$ contains some real number $r$. Set $W = \bigcup_{q < r} V_q$ and $\mathcal{K} = \{K_q : r < q < 1\}$. Clearly $W$ is open with $x \in W \subseteq U$, and $r \notin f(X)$ forces $W = \bigcap \mathcal{K}$. The family $\mathcal{K}$ is a nonempty filtered family of compact saturated sets. Given any open cover $\{U_i\}_{i \in I}$ of $W = \bigcap \mathcal{K}$, well-filteredness produces a member $K \in \mathcal{K}$ with $K \subseteq \bigcup_{i \in I} U_i$; compactness of $K$ then yields a finite subcover of $K$, hence of $W$. Thus $W$ is a compact open neighbourhood of $x$ inside $U$. $\blacksquare$
