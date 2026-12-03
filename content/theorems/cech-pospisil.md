---
name: The Čech–Pospíšil lower-character theorem
kind: general
status: lean
lean: TopologyByExample.CardinalFunctions.two_power_le_cardinal_of_le_localCharacter
references:
  - {source: juhasz-1980-cardinal, locator: 'pp. 60–61, Theorem 3.16'}
concerns:
  properties: [compact, t2]
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space and let $\kappa$ be an infinite cardinal. If the [local character](local-character-bases.md) satisfies $\chi(x, X) \ge \kappa$ for every $x \in X$, then $|X| \ge 2^\kappa$.

## Proof

*The countable case.* Suppose $\kappa = \aleph_0$. Then $X$ has no isolated points, since an isolated point has local character $1$. A closed subset $P \subseteq X$ is *perfect* if no point of $P$ is isolated in $P$. Starting from $P_\emptyset = X$, we construct a binary tree $(P_s)_{s \in 2^{<\omega}}$ of nonempty perfect closed subsets of $X$ such that $P_{s^\frown 0}$ and $P_{s^\frown 1}$ are disjoint subsets of $P_s$.

To split a nonempty perfect set $P$, pick two distinct points of $P$ (which exist because no point of $P$ is isolated in $P$). Since $X$ is compact Hausdorff (hence regular), choose open neighbourhoods $U$ and $V$ in $X$ of these points with $\overline{U} \cap \overline{V} = \emptyset$. Then $\overline{U \cap P}$ and $\overline{V \cap P}$ are disjoint nonempty closed subsets of $P$. Moreover, $\overline{U \cap P}$ is perfect: every point of $U \cap P$ is an accumulation point of $U \cap P$ because $U$ is open and $P$ is perfect, and every point of $\overline{U \cap P} \setminus (U \cap P)$ is a limit point of $U \cap P$. The same holds for $\overline{V \cap P}$.

Along each infinite branch $\sigma \in 2^{\mathbb{N}}$, the nested nonempty closed sets $P_{\sigma|_n}$ have nonempty intersection by compactness; pick a point $x_\sigma$ in this intersection. Two distinct branches first differ at some level $n$, so their chosen points lie in the disjoint children $P_{\sigma|_n^\frown 0}$ and $P_{\sigma|_n^\frown 1}$ and are therefore distinct. Thus $|X| \ge 2^{\aleph_0}$.

*Singleton intersections in compact Hausdorff spaces.* Suppose $x \in X$ satisfies $\{x\} = \bigcap_{i \in J} U_i$ where each $U_i$ is open and $|J| \le \mu$ for an infinite cardinal $\mu$. By regularity of $X$, choose for each $i \in J$ a closed neighbourhood $C_i$ of $x$ with $C_i \subseteq U_i$; then $\bigcap_{i \in J} C_i = \{x\}$. The finite intersections of the sets $C_i$ form a local base at $x$: if an open neighbourhood $W$ of $x$ contained no finite intersection of the $C_i$, then the closed sets $C_i \setminus W$ would have the finite intersection property, and compactness would give a point in $\bigcap_{i \in J} (C_i \setminus W) = \{x\} \setminus W = \emptyset$, a contradiction. Since $J$ has at most $\mu$ finite subsets, $\chi(x, X) \le \mu$.

*The uncountable case.* Suppose $\kappa > \aleph_0$, and identify $\kappa$ with its initial ordinal. By transfinite recursion on $\alpha < \kappa$, we assign to each binary sequence $s : \alpha \to \{0, 1\}$ a pair of disjoint closed $G_\delta$ sets $K_{s, 0}$ and $K_{s, 1}$ such that, setting $F_s = \bigcap_{\beta < \alpha} K_{s|_\beta, s(\beta)}$ (with $F_\emptyset = X$), both $F_s \cap K_{s, 0}$ and $F_s \cap K_{s, 1}$ are nonempty.

At stage $\alpha$, for a given $s : \alpha \to \{0, 1\}$, we first verify that $F_s$ is nonempty. Any nonempty finite collection of the closed sets $K_{s|_\beta, s(\beta)}$ ($\beta < \alpha$) has a largest index $\beta_0$, and by the induction hypothesis $K_{s|_{\beta_0}, s(\beta_0)}$ meets $F_{s|_{\beta_0}}$, which is contained in all the sets for $\beta < \beta_0$. Thus the defining closed sets have the finite intersection property, and compactness of $X$ gives $F_s \ne \emptyset$.

Next, $F_s$ cannot be a singleton: if $\alpha = 0$ then $F_\emptyset = X$ has no isolated points, while if $\alpha > 0$ then writing each closed $G_\delta$ set $K_{s|_\beta, s(\beta)}$ as a countable intersection of open sets expresses $F_s$ as the intersection of at most $\max(\aleph_0, |\alpha|) < \kappa$ open sets, so if $F_s = \{x\}$ the previous step would give $\chi(x, X) < \kappa$, contradicting $\chi(x, X) \ge \kappa$. Choose distinct points $x, y \in F_s$. Since the compact Hausdorff space $X$ is normal, Urysohn's lemma yields a continuous map $f : X \to I$ with $f(x) = 0$ and $f(y) = 1$. Put $K_{s, 0} = f^{-1}(\{0\})$ and $K_{s, 1} = f^{-1}(\{1\})$; these are disjoint closed $G_\delta$ sets (since $\{0\} = \bigcap_{n \ge 1} [0, 1/n)$ and $\{1\} = \bigcap_{n \ge 1} (1 - 1/n, 1]$) meeting $F_s$ at $x$ and $y$, respectively.

Along every full branch $\sigma : \kappa \to \{0, 1\}$, the closed sets $K_{\sigma|_\alpha, \sigma(\alpha)}$ ($\alpha < \kappa$) again have the finite intersection property, so compactness yields a point $x_\sigma$ in their intersection. Distinct branches first differ at some ordinal $\alpha < \kappa$, so their selected points lie in the disjoint sets $K_{\sigma|_\alpha, 0}$ and $K_{\sigma|_\alpha, 1}$ and are distinct. Thus $|X| \ge 2^\kappa$. $\blacksquare$
