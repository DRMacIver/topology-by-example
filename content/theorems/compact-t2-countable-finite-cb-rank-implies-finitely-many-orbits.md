---
name: Countable compact Hausdorff spaces of finite Cantor-Bendixson rank have finitely many orbits
kind: implication
hypotheses: [compact, t2, countable, finite-cantor-bendixson-rank]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.CountableCompactHausdorff.finitelyManyOrbits_of_compact_t2_countable_finiteCBRank
---
## Statement

Every [countable](../properties/countable.md) [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space of [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

Let $X$ have finite Cantor–Bendixson rank, so $X^{(k)} = \emptyset$ for some $k \in \mathbb{N}$. For every $x \in X$, define its rank $r(x) < k$ to be the largest integer with $x \in X^{(r(x))}$. We show that any two points $x, y \in X$ with $r(x) = r(y)$ lie in the same autohomeomorphism orbit, so there are at most $k$ orbits.

Using zero-dimensionality and compactness, show by induction on $m$ that any two countable compact Hausdorff spaces $A, B$ whose $m$-th derived sets are singletons $\{a\}$ and $\{b\}$ are homeomorphic via a map sending $a$ to $b$: choose decreasing clopen neighbourhood bases around $a$ and $b$ whose shells have derived rank at most $m - 1$, partition each shell into finitely many clopen pieces with unique top-rank points, and pair the infinitely many pieces of each maximal rank $m - 1$ (and absorb finitely many lower-rank clopen pieces into them) to build a homeomorphism between $A$ and $B$. Given $x, y \in X$ of the same rank $m$, if $x = y$ the identity suffices; otherwise take disjoint clopen neighbourhoods $U$ of $x$ and $V$ of $y$ whose $m$-th derived sets are $\{x\}$ and $\{y\}$, apply the classification to obtain a homeomorphism $h : U \to V$ with $h(x) = y$, and extend $h$ by $h^{-1}$ on $V$ and the identity on $X \setminus (U \cup V)$. $\blacksquare$
