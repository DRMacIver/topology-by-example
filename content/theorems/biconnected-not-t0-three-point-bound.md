---
name: Biconnected spaces that are not T₀ have at most three points
kind: general
status: lean
lean: TopologyByExample.BiconnectedSpace.exists_three_cover_of_not_t0
concerns:
  properties: [biconnected, t0, finite]
references:
  - {source: clontz-biconnected-t0, locator: "answer of 25 November 2023"}
---
## Statement

A [biconnected](../properties/biconnected.md) space that is not [T₀](../properties/t0.md) has at most three points.

## Proof

Suppose for contradiction that a biconnected space $X$ has at least four points and contains distinct points $a, b \in X$ belonging to the same open sets. Then $b \in \overline{\{a\}}$, so $\{a\} \subseteq \{a, b\} \subseteq \overline{\{a\}}$, which makes $\{a, b\}$ [connected](preconnected-between-closure.md). By the [disjoint-subset property of biconnected spaces](disjoint-connected-subsets-of-biconnected.md), every connected subset of $X \setminus \{a, b\}$ has at most one point; that is, $X \setminus \{a, b\}$ is totally disconnected.

*The pair $\{a, b\}$ is closed.* Because $a$ and $b$ belong to the same open sets, they belong to the same closed sets, so $\overline{\{a, b\}} = \overline{\{a\}}$. Suppose for contradiction that some point $c \in \overline{\{a\}}$ lies outside $\{a, b\}$. Then $\{a, c\}$ lies between $\{a\}$ and $\overline{\{a\}}$ and is therefore [connected](preconnected-between-closure.md). Because $X \setminus \{a, b\}$ is totally disconnected, $\{c\}$ is the connected component of $c$ in $X \setminus \{a, b\}$. As shown in the proof of [disjoint connected subsets of a biconnected space](disjoint-connected-subsets-of-biconnected.md), the complement $X \setminus \{c\}$ of a component of the complement of the connected set $\{a, b\}$ is connected.

Define $r : X \to X$ by $r(a) = b$ and $r(x) = x$ for $x \ne a$. For every open set $O \subseteq X$, we have $a \in O$ if and only if $b \in O$, so $r^{-1}(O) = O$; hence $r$ is continuous. Its image $r(X \setminus \{c\}) = X \setminus \{a, c\}$ is therefore connected, and since $X$ has at least four points, $X \setminus \{a, c\}$ contains $b$ and a fourth point. Thus $\{a, c\}$ and $X \setminus \{a, c\}$ are disjoint connected subsets each having at least two points, contradicting biconnectedness.

*Separating the complement.* Since $X$ has at least four points, the totally disconnected subspace $X \setminus \{a, b\}$ has at least two points and is therefore disconnected. Choose disjoint nonempty subsets $U, V$ partitioning $X \setminus \{a, b\}$ that are open in $X \setminus \{a, b\}$; because $\{a, b\}$ is closed, $U$ and $V$ are open in $X$. Define $f : X \to X$ by $f(x) = x$ for $x \in U$ and $f(x) = a$ for $x \in V \cup \{a, b\}$. For any open set $O \subseteq X$, if $a \in O$ then $b \in O$ as well, so $f^{-1}(O) = (O \cap U) \cup V \cup \{a, b\} = O \cup V$; if $a \notin O$ then $f^{-1}(O) = O \cap U$. In both cases $f^{-1}(O)$ is open, so $f$ is continuous, and its image $f(X) = U \cup \{a\}$ is connected. Exchanging the roles of $(U, a)$ and $(V, b)$ shows that $V \cup \{b\}$ is also connected. These two sets are disjoint and each has at least two points, again contradicting biconnectedness. $\blacksquare$
