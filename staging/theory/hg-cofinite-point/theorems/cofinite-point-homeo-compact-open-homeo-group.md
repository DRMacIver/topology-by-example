---
name: Cofinite-point extensions and the compact-open topology on the homeomorphism group
kind: transfer
operator: cofinite-point
clauses:
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - ~arg1.compact-open-homeo-group
  - result.compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.cofinitePoint_compact_open_homeo_group
---
## Statement

Let $X$ be a nonempty [Hausdorff](../properties/t2.md) space with no [isolated point](../properties/has-isolated-point.md), and let $E(X) = X \cup \{p\}$ be its [cofinite-point extension](../operators/cofinite-point.md). If the homeomorphism group of $X$ is a [topological group in the compact-open topology](../properties/compact-open-homeo-group.md), so is that of $E(X)$.

## Proof

A nonempty open subset of $X$ is infinite: if it were finite, deleting all but one of its points would leave an open singleton. Two points of $X$ have disjoint neighbourhoods in $X$, which are open in $E(X)$. On the other hand a neighbourhood of $p$ is cofinite, and a neighbourhood of a point of $X$ contains a nonempty open subset of $X$, so they meet. Hence $p$ is the only point of $E(X)$ that cannot be separated from any point by disjoint open sets, and every homeomorphism of $E(X)$ fixes $p$ and restricts to a homeomorphism of $X$. Conversely every homeomorphism $f$ of $X$ extends to $E(X)$ by fixing $p$: it carries open subsets of $X$ to open subsets of $X$ and cofinite sets to cofinite sets. So restriction is an isomorphism $\operatorname{Homeo}(E(X)) \cong \operatorname{Homeo}(X)$, and the orbits of $E(X)$ are $\{p\}$ and the orbits of $X$. Identify the two homeomorphism groups by restriction. For a compact set $K$ and an open set $U$ of $E(X)$, the set of homeomorphisms $h$ with $h(K) \subseteq U$ is of one of three kinds. If $p \notin K$, then $K$ is a compact subset of $X$ and the set is the compact-open subbasic set of $K$ and $U \cap X$ in $X$. If $p \in K$ and $p \notin U$, it is empty. If $p \in K$ and $p \in U$, then $F = X \setminus U$ is finite, and $h(K) \subseteq U$ says that each $f \in F$ is the image of some point of $X \setminus K$; so the set is $\bigcap_{f \in F} \bigcup_{b \notin K} \{h : h(b) = f\}$. Each set $\{h : h(b) = f\}$ is itself of the third kind, with $K = E(X) \setminus \{b\}$ and $U = E(X) \setminus \{f\}$. Composition and inversion are continuous with respect to the compact-open subbasic sets of $X$ by hypothesis, and with respect to the sets $\{h : h(b) = f\}$ because $g h (b) = f$ holds exactly when $h(b) = a$ and $g(a) = f$ for some $a$, and $h^{-1}(b) = f$ exactly when $h(f) = b$. Hence they are continuous in the compact-open topology of $E(X)$. $\blacksquare$
