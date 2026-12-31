---
name: Ultraconnected locally connected spaces with a dispersion point and at least three points carry an excluded point topology
kind: general
concerns:
  properties: [ultraconnected, has-dispersion-point, locally-connected, at-least-three-points]
status: lean
lean: TopologyByExample.exists_excludedPoint_of_ultraconnected_dispersion_locallyConnected
---
## Statement

If a space $X$ is [ultraconnected](../properties/ultraconnected.md), has a [dispersion point](../properties/has-dispersion-point.md), is [locally connected](../properties/locally-connected.md), and has [at least three points](../properties/at-least-three-points.md), then there exists $p \in X$ such that a set $U \subseteq X$ is open if and only if $U = X$ or $p \notin U$. That is, $X$ carries the [excluded point topology](../families/excluded-point-topologies/index.md) with excluded point $p$.

## Proof

Let $p \in X$ be a dispersion point. Because $|X| \ge 3$, the complement $X \setminus \{p\}$ contains at least two points. If $b \in \overline{\{a\}}$, then $\{a\} \subseteq \{a, b\} \subseteq \overline{\{a\}}$, so $\{a, b\}$ [is connected](preconnected-between-closure.md).

We first show that $p \in \overline{\{x\}}$ for every $x \in X$. This is immediate when $x = p$. Otherwise choose $y \in X \setminus \{p\}$ with $y \neq x$. By ultraconnectedness there exists $z \in \overline{\{x\}} \cap \overline{\{y\}}$. If $p \notin \overline{\{x\}}$, then $z \neq p$, so $\{x, z\} \cup \{y, z\}$ is a connected subset of $X \setminus \{p\}$ containing $x$ and $y$, contradicting that every connected subset of $X \setminus \{p\}$ has at most one point.

Next we show that $\{x\}$ is open for every $x \neq p$. Choose $y \in X \setminus \{p\}$ with $y \neq x$. If $x \in \overline{\{p\}}$, then, since $p \in \overline{\{y\}}$ by the previous step, $x \in \overline{\{y\}}$. This makes $\{x, y\}$ a two-point connected subset of $X \setminus \{p\}$, a contradiction. Thus $X \setminus \overline{\{p\}}$ is an open neighbourhood of $x$ avoiding $p$. By local connectedness, the connected component $C$ of $x$ in $X \setminus \overline{\{p\}}$ is open in $X$, and since $C \subseteq X \setminus \{p\}$, total disconnectedness of $X \setminus \{p\}$ forces $C = \{x\}$.

Now let $U \subseteq X$ be open. If $p \in U$, then for every $x \in X$ we have $p \in \overline{\{x\}}$ and therefore $x \in U$, so $U = X$. Conversely, $X$ is open, and every set $U$ with $p \notin U$ is the union of the open singletons $\{x\}$ for $x \in U$, hence open. $\blacksquare$
