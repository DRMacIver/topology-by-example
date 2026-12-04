---
name: Completely normal connected scattered spaces are strongly connected
kind: implication
hypotheses: [completely-normal, connected, scattered]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_completelyNormalSpace_preconnectedSpace_scatteredSpace
---
## Statement

Every [completely normal](../properties/completely-normal.md),
[connected](../properties/connected.md), [scattered](../properties/scattered.md)
space is [strongly connected](../properties/strongly-connected.md).

## Proof

Let $X$ be completely normal, connected, and scattered, and let $U \subseteq X$
be the open set of points $x \in X$ possessing an open neighbourhood on which
every continuous real-valued function on $X$ is constant. We show $U = X$, from
which connectedness forces every continuous function $g : X \to \mathbb{R}$ to
be constant.

First, if $U \neq X$, then $U$ contains no nonempty closed subset $F$ of $X$:
otherwise, since $F$ and $X \setminus U$ are disjoint nonempty closed sets in a
normal space, Urysohn's lemma gives a continuous function $f : X \to [0, 1]$
equal to $0$ on $F$ and $1$ on $X \setminus U$; by connectedness, $f^{-1}(0)$ is
not open, so some point $x \in f^{-1}(0) \subseteq U$ has no open neighbourhood
on which $f$ is constant, contradicting $x \in U$.

Now suppose for contradiction that $X \setminus U$ is nonempty. Because $X$ is
scattered, $X \setminus U$ contains a point $p$ isolated in $X \setminus U$, so
there is an open set $O \subseteq U \cup \{p\}$ containing $p$. The sets $\{p\}$
and $O^c \setminus \overline{\{p\}}$ are separated in $X$: $\{p\}$ misses the
closure of $O^c \setminus \overline{\{p\}}$ (which lies in the closed set $O^c$),
while $O^c \setminus \overline{\{p\}}$ misses $\overline{\{p\}}$. By complete
normality, there exist disjoint open sets $W_1 \ni p$ and
$W_2 \supseteq O^c \setminus \overline{\{p\}}$. Setting $W = W_1 \cap O$ gives an
open neighbourhood of $p$ whose closure $\overline{W}$ avoids $W_2$, so
$\overline{W} \subseteq U \cup \overline{\{p\}}$.

We claim that every continuous $g : X \to \mathbb{R}$ is constant on $W$.
Suppose instead that $g(z) \neq g(p)$ for some $z \in W$. Since $\{g(z)\}$ is
closed in $\mathbb{R}$, the set $F = \overline{W} \cap g^{-1}(\{g(z)\})$ is
closed and nonempty (containing $z$). Moreover, $g$ is constant on
$\overline{\{p\}}$ with value $g(p) \neq g(z)$, so $F$ misses $\overline{\{p\}}$
and therefore lies inside $U$, contradicting the first paragraph. Thus $p \in U$,
a contradiction. $\blacksquare$
