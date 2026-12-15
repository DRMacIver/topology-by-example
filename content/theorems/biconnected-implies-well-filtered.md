---
name: Biconnected spaces are well-filtered
kind: implication
hypotheses: [biconnected]
conclusion: well-filtered
status: lean
lean: TopologyByExample.BiconnectedSpace.wellFilteredSpace
---
## Statement

Every [biconnected](../properties/biconnected.md) space is [well-filtered](../properties/well-filtered.md). No separation axiom is assumed.

## Proof

Write $x \le y$ if $x \in \overline{\{y\}}$; saturated sets are the up-sets for this preorder.

*Lemma 1: if $\mathcal{C}$ is a filtered family of compact sets and $F$ is a closed set meeting every member of $\mathcal{C}$, then some irreducible closed set $A \subseteq F$ meets every member of $\mathcal{C}$.* Order the closed subsets of $F$ meeting every member of $\mathcal{C}$ by reverse inclusion. The intersection of a chain of them meets every $C \in \mathcal{C}$, since the traces on the compact set $C$ form a chain of nonempty closed subsets of $C$. By Zorn's lemma there is a minimal such set $A$; it is nonempty. If $A = A_1 \cup A_2$ with $A_1, A_2$ closed and proper, minimality gives $C_1, C_2 \in \mathcal{C}$ with $A_1 \cap C_1 = A_2 \cap C_2 = \emptyset$, and some $C_3 \in \mathcal{C}$ inside $C_1 \cap C_2$ then misses $A$, a contradiction. So $A$ is irreducible.

*Lemma 2: if $(T_i)_{i < \kappa}$ is a decreasing family of nonempty sets indexed by an infinite cardinal with empty intersection, there is a set $E$ such that every $T_i$ meets both $E$ and its complement.* For each point $x$ of the union let $\rho(x)$ be the least $i$ with $x \notin T_i$; then $x \in T_i$ exactly when $\rho(x) > i$. The set $R$ of values of $\rho$ has no greatest element (if $r \in R$, a point of $T_r$ has $\rho$-value above $r$), so list it increasingly as $(r_\beta)_{\beta < \lambda}$ with $\lambda$ a limit ordinal, and let $E$ be the set of $x$ with $\rho(x) = r_\beta$ for $\beta = \delta + k$, $\delta$ zero or a limit and $k$ even. Given $i$, a point of $T_i$ has $\rho$-value $r_\beta > i$; then $r_{\beta+1} > i$ too, and points with values $r_\beta$ and $r_{\beta + 1}$ lie in $T_i$, one in $E$ and one outside it.

Now let $\mathcal{K}$ be a filtered family of compact saturated sets and $U$ an open set with $\bigcap \mathcal{K} \subseteq U$, and suppose no member of $\mathcal{K}$ lies in $U$. By Lemma 1 with $F = X \setminus U$ there is an irreducible closed set $A$, disjoint from $U$, meeting every member of $\mathcal{K}$. It is not the closure of a point $a$: otherwise each $K \in \mathcal{K}$ contains a point $y \in A$, so $y \le a$ and $a \in K$ as $K$ is an up-set; then $a \in \bigcap \mathcal{K} \subseteq U$, while $a \in A$.

Call a set $D$ *big* if $A \cap O \subseteq D$ for some open $O$ with $A \cap O \ne \emptyset$. Since $A$ is irreducible, the intersection of two big sets is big, and a subset of a set that is not big is not big.

*(a) Exactly one of $D$ and $X \setminus D$ is big.* Not both, since $\emptyset$ is not big. If $D$ is not big, every nonempty relatively open subset of $A$ meets $X \setminus D$, so $A \setminus D$ is dense in $A$. If neither is big, $A \cap D$ and $A \setminus D$ are both dense in $A$, hence irreducible and so connected, and each has more than one point because $A$ is not the closure of a point. This contradicts the theorem that of two [disjoint connected subsets of a biconnected space](disjoint-connected-subsets-of-biconnected.md) one has at most one point.

*(b) A set $D$ that is not big contains no connected set with more than one point.* As in (a), $A \setminus D$ is dense in $A$, so it is connected with more than one point, and it is disjoint from any subset of $D$.

*(c) If $Y$ is not big, then $\overline{Y \cap A}$ is not big.* Suppose $A \cap O \subseteq \overline{Y \cap A}$ with $A \cap O \ne \emptyset$. By (a) the set $X \setminus Y$ is big, so $A \cap O' \subseteq X \setminus Y$ for some open $O'$ with $A \cap O'$ nonempty; then $A \cap O \cap O'$ is nonempty, relatively open in $A$ and inside $\overline{Y \cap A}$, so it meets $Y$, yet it lies in $X \setminus Y$.

*(d) A closed set $F$ that is not big and meets every member of a filtered family $\mathcal{C}$ of compact sets meets $\bigcap \mathcal{C}$.* By Lemma 1 there is an irreducible closed $A' \subseteq F$ meeting every member of $\mathcal{C}$. It is connected and not big, so by (b) it is a single point, which lies in every member of $\mathcal{C}$.

*(e) Every big set $D$ contains $K \cap A$ for some $K \in \mathcal{K}$.* Otherwise every $K$ meets $A \setminus D$. The set $X \setminus D$ is not big by (a), so the closed set $\overline{A \setminus D}$ is not big by (c), so by (d) it contains a point of $\bigcap \mathcal{K} \subseteq U$; but it lies in $A$, which misses $U$.

*(f) Every $K \in \mathcal{K}$ is big.* Otherwise $X \setminus K$ is big by (a), so by (e) it contains $K' \cap A$ for some $K' \in \mathcal{K}$; a member of $\mathcal{K}$ inside $K \cap K'$ would then miss $A$.

For $a \in A$ the set $X \setminus \{a\}$ is big, since it contains $A \setminus \overline{\{a\}}$, which is nonempty and relatively open in $A$. The intersection of these sets is $X \setminus A$, which is not big. Choose a family $\mathcal{S}$ of big sets whose intersection $N$ is not big, of least possible cardinality $\kappa$; $\kappa$ is infinite since finite intersections of big sets are big. Index it as $(S_i)_{i < \kappa}$. By (a), $X \setminus N$ is big. By recursion choose $M_i \in \mathcal{K}$ with
$$M_i \cap A \subseteq S_i \cap (X \setminus N) \cap \bigcap_{j < i} M_j,$$
using (e): the right-hand side is the intersection of fewer than $\kappa$ big sets (by (f)), so it is big by the choice of $\kappa$. The traces $T_i = M_i \cap A$ are nonempty, compact (closed subsets of compact sets) and decreasing, and $\bigcap_i T_i \subseteq N \cap (X \setminus N) = \emptyset$.

Take $E$ as in Lemma 2. By (a) one of $E$ and $X \setminus E$, call it $Y$, is not big, and $Y$ meets every $T_i$. By (c) the closed set $\overline{Y \cap A}$ is not big, and it meets every $T_i$, so by (d) it meets $\bigcap_i T_i = \emptyset$, a contradiction. $\blacksquare$
