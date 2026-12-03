---
name: Points outside the closure of a closed set in the power of the one-point compactification
status: lean
lean: TopologyByExample.FranklinRajagopalan.notMem_closure_image_of_isStationary
order: 1
---
## Statement

Use the notation of the [Franklin–Rajagopalan space](../../franklin-rajagopalan-space/index.md)
$X$, and let $X^*$ be its
[one-point compactification](../../../operators/one-point-compactification.md), with new
point $\infty$. Regard $X^{\mathbb{N}}$ as a subset of $(X^*)^{\mathbb{N}}$, which
carries the product topology. A set of indices is *closed unbounded* if every
index is at most some element of it and it contains the least upper bound of each
of its nonempty subsets that has a least upper bound among the indices. A set of
indices is *stationary* if it meets every closed unbounded set. For
$p \in (X^*)^{\mathbb{N}}$ and an index $\delta$ let $p[\delta] \in X^{\mathbb{N}}$
be the sequence obtained from $p$ by replacing every coordinate equal to $\infty$
by $\delta$.

Let $A$ be a closed subset of $X^{\mathbb{N}}$ and $p \in (X^*)^{\mathbb{N}}$. If
$p[\delta] \notin A$ for every $\delta$ in some stationary set $S$ of indices, then
$p$ is not in the closure of $A$ in $(X^*)^{\mathbb{N}}$.

## Proof

The indices form the least ordinal of cardinality $\mathfrak{t}$, by the theorem
that [the least ordinal that indexes a tower is the initial ordinal of the tower number](../../../theorems/tower-length-initial-ordinal.md),
and $\mathfrak{t}$ is [regular](../../../theorems/tower-number-regular.md) and
[uncountable](../../../theorems/tower-number-uncountable.md). So the following
standard facts about stationary subsets of a regular uncountable cardinal apply to
the indices: the intersection of a stationary set with a closed unbounded set is
stationary, and in particular so is $S \cap \{\delta : \delta > \rho\}$ for each
index $\rho$; a stationary set is unbounded; if a stationary set is the union of
countably many sets, one of them is stationary; and, by *Fodor's lemma*, if $g$ is
a function on a stationary set $S'$ with $g(\delta) < \delta$ for every
$\delta \in S'$, then $g$ is constant on a stationary subset of $S'$.

*Neighbourhoods of the points $p[\delta]$.* Let $\mathcal{B}$ be the set of pairs
$(g, G)$ with $g \in \{-1\}$ or $g$ an index, and $G \subseteq \mathbb{N}$ finite.
Call $(g, G) \in \mathcal{B}$ *admissible* at $x \in X$ if $x$ is a natural number,
or $x$ is an index and $g < x$. For such a pair let $N(x, g, G) = \{x\}$ if $x$ is a
natural number, and $N(x, g, G) = B(g, x, G)$ if $x$ is an index. These sets, over
the pairs admissible at $x$, form a neighbourhood base of open sets at $x$, so
the sets
$$\{z \in X^{\mathbb{N}} : z_j \in N(y_j, g_j, G_j) \text{ for all } j < m\},$$
with $m \in \mathbb{N}$ and pairs $(g_j, G_j)$ admissible at $y_j$, form a neighbourhood base
at $y \in X^{\mathbb{N}}$. Take $g_j = -1$ and $G_j = \emptyset$ where $y_j$ is a
natural number.

By [the theorem that every countable set of indices of a tower is bounded](../../../theorems/tower-countable-sets-bounded.md)
there is an index $\rho$ greater than every coordinate of $p$ that is an index. For
each $\delta \in S$ with $\delta > \rho$, the complement of $A$ is a neighbourhood of
$p[\delta]$, so we may choose $m_\delta$ and pairs $(g_{\delta, j}, G_{\delta, j})$,
$j < m_\delta$, as above, such that
$$\{z : z_j \in N(p[\delta]_j, g_{\delta, j}, G_{\delta, j}) \text{ for all } j < m_\delta\}$$
misses $A$. Then $g_{\delta, j} < \delta$ for every $j$: if $p_j = \infty$, then
$g_{\delta, j} < p[\delta]_j = \delta$; if $p_j$ is an index, then
$g_{\delta, j} < p_j < \rho < \delta$; and if $p_j$ is a natural number, then
$g_{\delta, j} = -1$.

*Pressing down.* The number $m_\delta$ takes countably many values on the stationary
set $S \cap \{\delta : \delta > \rho\}$, so it is constant, equal to $m$, on a
stationary subset. Treat $j = 0, 1, \dots, m - 1$ in turn. The function
$\delta \mapsto g_{\delta, j}$ is $-1$ on one part of the current stationary set and
an index below $\delta$ on the other; one part is stationary, and on it the function
is constant, in the second case by Fodor's lemma. Since there are countably many
finite subsets of $\mathbb{N}$, the set $G_{\delta, j}$ is then constant on a smaller
stationary set. At the end there is a stationary set $E \subseteq S$ and pairs
$(g_j, G_j)$, $j < m$, with $m_\delta = m$ and
$(g_{\delta, j}, G_{\delta, j}) = (g_j, G_j)$ for all $\delta \in E$ and $j < m$.

*One basic set for all coordinates.* Choose an index $\gamma$ at least every $g_j$
that is an index, and let
$F = \bigcup_{j < m} \big(G_j \cup (C_{g_j} \setminus C_\gamma)\big)$, which is
finite by property 2. Then, for every index $\delta$ and $j < m$, with the formula
for $B$ applied to any two indices,
$B(\gamma, \delta, F) \subseteq B(g_j, \delta, G_j)$: an index in
$B(\gamma, \delta, F)$ is above $\gamma \ge g_j$, and a natural number in it lies
in $C_\delta$ and outside $C_\gamma$ and $C_{g_j} \setminus C_\gamma$, hence
outside $C_{g_j}$, and outside $G_j$.

*A neighbourhood of $p$ missing $A$.* The stationary set $E$ is unbounded. Let
$T = \{j < m : p_j = \infty\}$. Since
[coordinates outside a compact set lie in one basic set](../../franklin-rajagopalan-space/results/coordinates-avoiding-compact-set.md),
there is a compact $K \subseteq X$ such that every $z \in X^{\mathbb{N}}$ with
$z_j \notin K$ for all $j \in T$ has $z_j \in B(\gamma, \delta, F)$ for all
$j \in T$, for some $\delta \in E$. The space $X$ is
[Hausdorff](../../franklin-rajagopalan-space/t2.md), so $K$ is closed and
$X^* \setminus K$ is open in $X^*$. Let $W$ be the set of
$z \in (X^*)^{\mathbb{N}}$ such that, for each $j < m$, $z_j \in X^* \setminus K$ if
$p_j = \infty$, and $z_j \in N(p_j, g_j, G_j)$ if $p_j \in X$. Since $X$ is open in
$X^*$, each $N(p_j, g_j, G_j)$ is open in $X^*$, so $W$ is open. It contains $p$: $\infty \notin K$, and for $p_j \in X$ the pair
$(g_j, G_j)$ is admissible at $p[\delta]_j = p_j$ for $\delta \in E$, so
$p_j \in N(p_j, g_j, G_j)$.

Suppose that $W$ contains a point $a \in A$. Then $a_j \notin K$ for $j \in T$, so
there is $\delta \in E$ with $a_j \in B(\gamma, \delta, F) \subseteq B(g_j, \delta, G_j)
= N(p[\delta]_j, g_j, G_j)$ for every $j \in T$. For $j < m$ not in $T$,
$a_j \in N(p_j, g_j, G_j) = N(p[\delta]_j, g_j, G_j)$. So $a$ lies in the
neighbourhood of $p[\delta]$ chosen to miss $A$, a contradiction. Hence $W$ is a
neighbourhood of $p$ that misses $A$, and $p$ is not in the closure of $A$.
$\blacksquare$
