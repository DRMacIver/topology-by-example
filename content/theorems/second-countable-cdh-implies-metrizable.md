---
name: Second-countable countable dense homogeneous spaces are metrizable
kind: implication
hypotheses: [second-countable, countable-dense-homogeneous]
conclusion: metrizable
status: lean
lean: TopologyByExample.metrizable_of_secondCountable_cdh
---
## Statement

Every [second-countable](../properties/second-countable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space is [metrizable](../properties/metrizable.md).

## Proof

Let $Y$ be second-countable and countable dense homogeneous, and fix a countable basis $\mathcal{B}$ of nonempty open sets. By the result that [separable countable dense homogeneous spaces are T₁](separable-cdh-implies-t1.md), $Y$ is $T_1$.

*Step 1: a countable dense set meeting each basic frontier finitely often.* Enumerate $\mathcal{B}$ by an injection $r \colon \mathcal{B} \to \mathbb{N}$. For each open set $V$, the complement of its frontier $\operatorname{Fr}(V)$ is dense (since $\operatorname{Fr}(V)$ has empty interior). Hence for every $U \in \mathcal{B}$, we may pick a point $p(U) \in U$ avoiding $\operatorname{Fr}(V)$ for all finitely many $V \in \mathcal{B}$ with $r(V) \le r(U)$. The set $E = \{p(U) : U \in \mathcal{B}\}$ is countable and dense, and for any $V \in \mathcal{B}$ the intersection $E \cap \operatorname{Fr}(V)$ is contained in $\{p(U) : r(U) < r(V)\}$, which is finite.

*Step 2: shrinking neighbourhoods up to finite errors.* Given an open set $W$ and $x \in W$, we claim there is an open neighbourhood $V$ of $x$ such that $\overline{V} \setminus W$ is finite. Otherwise, for each $U \in \mathcal{B}$ containing $x$ we may choose a countably infinite subset $S_U \subseteq \overline{U} \setminus W$. The union $E \cup \bigcup_{x \in U \in \mathcal{B}} S_U$ is countable and dense, so countable dense homogeneity provides an autohomeomorphism $f$ mapping it onto $E$. Choose $A \in \mathcal{B}$ with $f(x) \in A \subseteq f(W)$, and then choose $U \in \mathcal{B}$ with $x \in U \subseteq f^{-1}(A)$. For every $y \in S_U$, we have $f(y) \in E$, $f(y) \in f(\overline{U}) \subseteq \overline{A}$, and $f(y) \notin A$ (since $A \subseteq f(W)$ and $y \notin W$). Thus $f$ injects the infinite set $S_U$ into $E \cap \operatorname{Fr}(A)$, contradicting Step 1.

*Step 3: $Y$ is Hausdorff.* For each $x \in Y$, let $C(x)$ be the set of points $y \in Y$ lying in $\overline{U}$ for every open neighbourhood $U$ of $x$. For each $V \in \mathcal{B}$ containing $x$, Step 2 yields an open neighbourhood $V'$ of $x$ with $\overline{V'} \setminus V$ finite, so $C(x) \setminus V \subseteq \overline{V'} \setminus V$ is finite. Since $Y$ is $T_1$, every $y \in C(x) \setminus \{x\}$ misses some $V \in \mathcal{B}$ containing $x$, so $C(x)$ is countable.

Suppose for contradiction that two distinct points $x, y \in Y$ fail to have disjoint open neighbourhoods; then $y \in C(x)$. Fix a countable dense set $D \subseteq Y$, and close it iteratively under $C$: set $E_0 = D$, $E_{n+1} = \bigcup_{z \in E_n} C(z)$, and $E = \bigcup_{n \in \mathbb{N}} E_n$. Then $E$ is countable and dense. Meanwhile, because $Y$ is $T_1$ and $U \setminus \{y\}$ is nonempty for every open set $U$ (otherwise $U = \{y\}$ separates $y$ from $x$), the set $S = (D \setminus \{y\}) \cup \{x\}$ is countable and dense. An autohomeomorphism $f$ sending $S$ onto $E$ carries $x$ into some $E_n$. By continuity, $y \in C(x)$ implies $f(y) \in C(f(x)) \subseteq E_{n+1} \subseteq E = f(S)$, so $y \in S$, contradicting $y \neq x$ and $y \notin D \setminus \{y\}$.

*Step 4: $Y$ is regular and hence metrizable.* Let $x \in Y$ and let $W$ be an open neighbourhood of $x$. Step 2 gives an open neighbourhood $V$ of $x$ such that $F = \overline{V} \setminus W$ is finite. Because $Y$ is Hausdorff and $x \notin F$, the finite (hence compact) set $F$ and the point $x$ admit disjoint open neighbourhoods $A \supseteq F$ and $B \ni x$. Then $V \cap B$ is an open neighbourhood of $x$ contained in the closed set $\overline{V} \setminus A \subseteq W$. Thus $Y$ is regular, Hausdorff, and second-countable, hence metrizable by Urysohn's metrization theorem. $\blacksquare$
