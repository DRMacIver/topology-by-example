---
name: Normal paracompact connected scattered spaces are strongly connected
kind: implication
hypotheses: [normal, paracompact, connected, scattered]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_normalSpace_of_paracompactSpace_of_scatteredSpace
---
## Statement

Every [normal](../properties/normal.md), [paracompact](../properties/paracompact.md),
[connected](../properties/connected.md), [scattered](../properties/scattered.md) space is
[strongly connected](../properties/strongly-connected.md).

## Proof

Call a topological space *ultranormal* if every pair of disjoint closed subsets $A$ and $B$ is
separated by a clopen set $U$ with $A \subseteq U$ and $U \cap B = \emptyset$. Any closed subspace
of an ultranormal space is ultranormal by intersecting a clopen separator in the ambient space with
the subspace. We show that every normal, paracompact, scattered space $X$ is ultranormal. Once
this is established, if $X$ is also connected and $f : X \to \mathbb{R}$ is continuous with
$f(x) \ne f(y)$, then the disjoint nonempty closed fibres $f^{-1}(\{f(x)\})$ and
$f^{-1}(\{f(y)\})$ would be separated by a clopen set, contradicting connectedness.

For any space $Y$ and ordinal $\alpha$, define the transfinite Cantor–Bendixson derivatives
$Y^{(\alpha)}$ by $Y^{(0)} = Y$,
$$Y^{(\alpha + 1)} = \{y \in Y^{(\alpha)} : y \text{ is an accumulation point of } Y^{(\alpha)}\},$$
and $Y^{(\lambda)} = \bigcap_{\beta < \lambda} Y^{(\beta)}$ for limit ordinals $\lambda$. By
transfinite induction on $\alpha$, the sets $Y^{(\alpha)}$ decrease with $\alpha$, and for any
subspace $C \subseteq Y$ we have $C^{(\alpha)} \subseteq Y^{(\alpha)}$. Because the decreasing
family $\{X^{(\alpha)}\}$ must eventually stabilize at a dense-in-itself subset and $X$ is
scattered, there exists an ordinal $\alpha$ with $X^{(\alpha)} = \emptyset$.

*Claim 1: locally finite closed sum theorem for ultranormality.* If a space $Y$ has a locally
finite cover $\{F_i\}_{i \in I}$ by closed ultranormal subspaces, then $Y$ is ultranormal. The
proof is identical to Claim 1 of the theorem that
[paracompact Hausdorff scattered spaces are zero-dimensional](paracompact-t2-scattered-implies-zero-dimensional.md):
well-ordering $I$ and choosing clopen partitions $F_i = C_i \cup D_i$ recursively to extend the
closed unions $A \cup \bigcup_{j < i} C_j$ and $B \cup \bigcup_{j < i} D_j$ yields disjoint closed
unions $U = A \cup \bigcup_{i \in I} C_i$ and $V = B \cup \bigcup_{i \in I} D_i$ covering $Y$, so
$U$ is clopen with $A \subseteq U$ and $U \cap B = \emptyset$.

*Claim 2: local ultranormality implies ultranormality.* If $Y$ is paracompact and every point
$x \in Y$ has an open neighbourhood $N_x$ whose closure $\overline{N_x}$ is ultranormal, then $Y$
is ultranormal. Indeed, $\{N_x : x \in Y\}$ has a locally finite open refinement
$\{W_i\}_{i \in I}$ covering $Y$. Then $\{\overline{W_i}\}_{i \in I}$ is a locally finite closed
cover of $Y$, and each $\overline{W_i}$ is a closed subset of some ultranormal $\overline{N_x}$,
hence ultranormal. Claim 1 then implies that $Y$ is ultranormal.

*Claim 3: transfinite induction on $\alpha$.* We prove by transfinite induction on $\alpha$ that
every normal, paracompact space $Y$ with $Y^{(\alpha)} = \emptyset$ is ultranormal.

- *Base case $\alpha = 0$.* Then $Y = Y^{(0)} = \emptyset$, which is vacuously ultranormal.

- *Successor case $\alpha = \beta + 1$.* Suppose every normal, paracompact space $Z$ with
  $Z^{(\beta)} = \emptyset$ is ultranormal. Let $Y$ be normal and paracompact with
  $Y^{(\beta + 1)} = \emptyset$. For every $y \in Y$, because $y \notin Y^{(\beta + 1)}$, there is
  a unique ordinal $\gamma(y) \le \beta$ with $y \in Y^{(\gamma(y))} \setminus Y^{(\gamma(y) + 1)}$;
  hence there exists an open neighbourhood $U_y$ of $y$ with
  $U_y \cap Y^{(\gamma(y))} = \{y\}$. Since $Y$ is paracompact, $\{U_y : y \in Y\}$ has a locally
  finite open refinement $\{V_i\}_{i \in I}$ with $V_i \subseteq U_{y_i}$ for each $i \in I$.

  Fix $x \in Y$ and choose an open neighbourhood $N$ of $x$ meeting $V_i$ only for $i$ in a finite
  subset $S \subseteq I$. For every $z \in \overline{N}$, picking $i \in I$ with $z \in V_i$ forces
  $V_i \cap N \ne \emptyset$, so $i \in S$ and $z \in U_{y_i}$. Set $K = \overline{N}$. Because
  [closed subspaces of normal spaces are normal](closed-subspace-normal.md) and
  [closed subspaces of paracompact spaces are paracompact](closed-subspace-paracompact.md), $K$ is
  normal and paracompact. Moreover, $K \cap Y^{(\beta)} \subseteq \{y_i : i \in S\}$ is finite: if
  $z \in K \cap Y^{(\beta)}$ lies in $U_{y_i}$, then $\gamma(y_i) < \beta$ is impossible (as
  $\gamma(y_i) + 1 \le \beta$ would put $z \in Y^{(\gamma(y_i))}$, forcing $z = y_i$ and hence
  $y_i \in Y^{(\gamma(y_i) + 1)}$), so $\gamma(y_i) = \beta$ and $z = y_i$.

  We show that $K$ is ultranormal. Let $A, B \subseteq K$ be disjoint closed sets. By
  [Urysohn's lemma](urysohns-lemma.md), there is a continuous function $g : K \to \mathbb{R}$ equal
  to $0$ on $A$ and $1$ on $B$. Because $D_{\mathrm{top}} = K \cap Y^{(\beta)}$ is finite, the set
  $\{g(z) : z \in D_{\mathrm{top}},\; g(z) > 0\} \cup \{1\}$ has a least element $t_0 \in (0, 1]$,
  and no point of $D_{\mathrm{top}}$ maps into $(0, t_0)$. Put $r_j = (j + 1) t_0 / 5$ for
  $j \in \{0, 1, 2, 3\}$, so $0 < r_0 < r_1 < r_2 < r_3 < t_0 \le 1$, and let
  $Z = g^{-1}([r_0, r_3]) \subseteq K$. Then $Z$ is closed in $K$, hence normal and paracompact,
  and $Z^{(\beta)} \subseteq Z \cap Y^{(\beta)} = \emptyset$. By the induction hypothesis, $Z$ is
  ultranormal, so there is a clopen subset $D$ of $Z$ containing $Z \cap g^{-1}((-\infty, r_1])$
  and disjoint from $Z \cap g^{-1}([r_2, \infty))$.

  Set $C = g^{-1}((-\infty, r_0)) \cup D \subseteq K$. Any $z \in K$ with $g(z) = r_0$ lies in
  $Z \cap g^{-1}((-\infty, r_1]) \subseteq D$, so $C = g^{-1}((-\infty, r_0]) \cup D$ is closed in
  $K$. Similarly, any $z \in K$ with $g(z) \ge r_3$ lies outside $g^{-1}((-\infty, r_0))$ and
  outside $D$ (since $r_3 > r_2$), so $K \setminus C = (Z \setminus D) \cup g^{-1}([r_3, \infty))$
  is closed in $K$, making $C$ open in $K$. Finally, $A \subseteq g^{-1}(\{0\}) \subseteq C$ and
  $B \subseteq g^{-1}(\{1\}) \subseteq K \setminus C$. Thus $K = \overline{N}$ is ultranormal. By
  Claim 2, $Y$ is ultranormal.

- *Limit case $\alpha > 0$ a limit ordinal.* Suppose every normal, paracompact space $Z$ with
  $Z^{(\beta)} = \emptyset$ for some $\beta < \alpha$ is ultranormal, and let $Y$ be normal and
  paracompact with $Y^{(\alpha)} = \emptyset$. As above, each $y \in Y$ has a stage
  $\gamma(y) < \alpha$ and an open neighbourhood $U_y$ with $U_y \cap Y^{(\gamma(y))} = \{y\}$. Take
  a locally finite open refinement $\{V_i\}_{i \in I}$ with $V_i \subseteq U_{y_i}$. For any
  $x \in Y$, choose an open neighbourhood $N$ of $x$ meeting $V_i$ only for $i$ in a finite subset
  $S \subseteq I$, so $K = \overline{N} \subseteq \bigcup_{i \in S} U_{y_i}$. Because $\alpha$ is a
  limit ordinal and $S$ is finite, there exists $\beta < \alpha$ with $\gamma(y_i) + 1 \le \beta$
  for every $i \in S$ (taking $\beta = 0$ if $S$ is empty, or the maximum of $\gamma(y_i) + 1$ for
  $i \in S$). Every $z \in K$ lies in some $U_{y_i}$ ($i \in S$), so $z \notin Y^{(\gamma(y_i) + 1)}$
  and hence $z \notin Y^{(\beta)}$. Thus $K^{(\beta)} \subseteq K \cap Y^{(\beta)} = \emptyset$.
  Since $K$ is closed in $Y$, it is normal and paracompact, so the induction hypothesis makes
  $K = \overline{N}$ ultranormal. By Claim 2, $Y$ is ultranormal.

Applying Claim 3 to $X$ completes the proof. $\blacksquare$
