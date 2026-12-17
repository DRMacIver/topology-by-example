---
name: Finite-boundary neighbourhoods in dendrites
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.exists_finite_boundary_neighborhood
references:
- source: nadler-continuum-theory
  locator: 10.20.1, p. 173
---
## Statement

Let $X$ be a compact metric [locally path connected](../properties/locally-path-connected.md) [injectively path connected](../properties/injectively-path-connected.md) space containing no [simple closed curve](no-circle-unique-arcs.md). For every $p \in X$ and every open neighbourhood $U$ of $p$, there is an open set $V$ with $p \in V \subseteq U$ whose boundary $\partial V$ is finite.

## Proof

If $U = X$, then $V = X$ has empty boundary. Suppose $X \setminus U$ is nonempty. Because $X$ is locally path connected, it is [locally connected](locally-path-connected-implies-locally-connected.md), so every connected component of every open subset of $X$ is open.

For each $y \in X \setminus U$, we have $y \ne p$, so injective path connectedness gives an arc $\gamma_y : I \to X$ from $p$ to $y$. Because $\gamma_y^{-1}(U)$ is an open neighbourhood of $0$ in $I$, there is $t \in (0, 1)$ such that $c_y = \gamma_y(t) \in U$; injectivity of $\gamma_y$ gives $c_y \ne p$, and $c_y \in U$ gives $c_y \ne y$.

Let $V_y$ be the connected component of $X \setminus \{c_y\}$ containing $p$. Since $X$ is a metric space, $X \setminus \{c_y\}$ is open, so every connected component of $X \setminus \{c_y\}$ — in particular $V_y$ — is open. Every point of $(X \setminus \{c_y\}) \setminus V_y$ belongs to another connected component of $X \setminus \{c_y\}$, which is an open neighbourhood disjoint from $V_y$; hence $\overline{V_y} \subseteq V_y \cup \{c_y\}$. Moreover, $y \notin V_y$: otherwise the connected set $V_y$ would contain both $p$ and $y$, so because $X$ contains no simple closed curve, [connected sets contain arcs between their points](no-circle-connected-sets-contain-arcs.md), forcing $c_y \in \gamma_y(I) \subseteq V_y$, a contradiction. Since $y \ne c_y$, it follows that $y \notin \overline{V_y}$.

Thus the open sets $X \setminus \overline{V_y}$ ($y \in X \setminus U$) cover the closed, hence compact, set $X \setminus U$. Choose a finite subset $F \subseteq X \setminus U$ such that $X \setminus U \subseteq \bigcup_{y \in F} (X \setminus \overline{V_y})$, and set $V = \bigcap_{y \in F} V_y$. Then $V$ is an open neighbourhood of $p$. Every $w \in X \setminus U$ lies outside $\overline{V_y} \supseteq V_y$ for some $y \in F$, so $V \subseteq U$. Finally, if $z \in \partial V = \overline{V} \setminus V$ differed from $c_y$ for every $y \in F$, then for each $y \in F$ we would have $z \in \overline{V} \subseteq \overline{V_y}$ and $z \ne c_y$, hence $z \in V_y$; this would give $z \in V$, contradicting $z \in \partial V$. Therefore $\partial V \subseteq \{c_y : y \in F\}$, which is finite. $\blacksquare$
