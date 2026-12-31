# An anticompact D-space from an oscillation colouring

[Longer arguments](README.md) · [Earlier notes on E092](../arguments/dense.md#e092)

**Proposed construction.** Separate the countable dense set by a deletion ideal. Every infinite subset of it contains an infinite closed discrete subset.

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [D-space (van Douwen)](../../../content/properties/van-douwen-d-space.md)

**Excluded**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countably infinite](../../../content/properties/countably-infinite.md)

## Review of the argument

The construction looks sound to me. I checked the progression used in the colouring argument against [Moore, Lemma 4.1](https://arxiv.org/pdf/math/0501524). With a single column the oscillation counts increase by one at each step, as required. The extra tail coordinates are beyond the indices needed in the thinning argument. Each infinite subset of the added countable dense set contains an infinite subset belonging to the deletion ideal. Those subsets are closed discrete, which is essential for anticompactness. Covering the old part first really does leave a closed subset of the isolated part for the D-space argument.

## Working argument

### An example in ZFC

Yes. I use the following known combinatorial theorem from J. T. Moore's solution of the L-space problem, in its single-column case. This is the substantive external mathematical theorem used in the argument.

Write $\mathbb T$ for the circle group. There is a map
$$
c:\{(\xi,\beta):\xi<\beta<\omega_1\}\longrightarrow\mathbb T
$$
with the following property. For any positive integer $k$, any uncountable pairwise disjoint family $\mathcal A$ of $k$-element subsets of $\omega_1$, any uncountable $B\subseteq\omega_1$ and any nonempty open arcs $V_i$ for $i<k$, there are $a\in\mathcal A$ and $\beta\in B$ with
$$
\max a<\beta,\qquad c(a(i),\beta)\in V_i\quad(i<k),
$$
where $a(i)$ is the increasing enumeration. Equivalently one can use Moore's oscillation theorem giving, for each finite $N$, a common $a$ and $N$ ordinals $\beta_j$ above $a$ in $B$ with the oscillations at $(a(i),\beta_j)$ equal to the oscillations at $(a(i),\beta_0)$ plus $j$. Indeed, take $c(\xi,\beta)=z_\xi^{\operatorname{osc}(\xi,\beta)+1}$ for a multiplicatively independent family of circle elements. For each $a$, the positive powers of the tuple $(z_{a(i)})_{i<k}$ are dense by Kronecker's theorem, so finitely many inverse translates of $\prod_i V_i$ by its first powers cover the torus by compactness. Thin $\mathcal A$ to an uncountable subfamily with a common finite bound $N$ on the powers needed, counting from zero. The progression just stated then gives the desired hit.

#### A hereditarily Lindelöf space in which all countable sets are closed discrete

Partition $\omega_1$ into uncountable sets $S_\alpha$ for $\alpha<\omega_1$. For $\beta<\omega_1$ define $y_\beta\in\mathbb T^{\omega_1}$ by
$$
y_\beta(\xi)=
\begin{cases}
c(\xi,\beta)&\xi<\beta,\\
-1&\xi\ge\beta\text{ and }\xi\in S_\beta,\\
1&\text{otherwise}.
\end{cases}
$$
Let $Y$ be their subspace. For any countable set of indices and any $\alpha$, choose $\xi\in S_\alpha$ above all those indices and $\alpha$. At coordinate $\xi$, $y_\alpha$ has value $-1$ and all the other points in the specified list have value $1$. This proves distinctness and shows that every countable subset of $Y$ is closed discrete.

To prove hereditary Lindelöfness suppose some subspace has an open cover with no countable subcover. Recursively for $\eta<\omega_1$ pick a point $y_{\beta_\eta}$ in that subspace missed by all earlier chosen cover members, choose a cover member containing it, and a basic cylinder $U_\eta$ around it whose trace on the subspace lies in that member. Thus $y_{\beta_\theta}\notin U_\eta$ whenever $\theta>\eta$. The indices $\beta_\eta$ are distinct.

Use arcs from a countable base. Thin to an uncountable set on which the finite supports form a delta system with root $r$, the arcs at the root are fixed, and the petals (supports minus $r$) have a fixed size $k$ and fixed ordered list of arcs. Empty petals immediately contradict the exclusion of later points. Otherwise thin further to a sequence of length $\omega_1$, in the original order, such that every petal and point index at each stage are entirely above all earlier petals and point indices. This is possible since bounded sets of ordinals below $\omega_1$ are countable, petals are disjoint and indices distinct. Apply the stated theorem to the petals and the set of point indices, with the fixed petal arcs. To guarantee a strictly later point, take petals from even stages and point indices from odd stages (or any two disjoint uncountable sets of stages). The resulting point satisfies all the petal tests by the first case of the definition, and the root tests by thinning. This contradicts the exclusion. Thus $Y$ is hereditarily Lindelöf.

#### Adjoining countably many isolated points

Choose a sequence $q_n\in\mathbb T^{\omega_1}$ meeting every nonempty basic open cylinder infinitely often. For completeness, assign distinct binary sequences to the coordinates. For each finite length $m$ and every map from the binary strings of length $m$ into a fixed countable dense subset of the circle, use the point obtained by evaluating the map on the length-$m$ prefix at each coordinate. There are countably many choices and any finite list of distinct coordinates has distinct prefixes for sufficiently large $m$. Enumerate with repetitions.

Use $D=\mathbb N\times\mathbb N$ disjoint from $Y$ and put $X=Y\sqcup D$. Points of $D$ are isolated. Write $p:X\to\mathbb T^{\omega_1}$ for the inclusion on $Y$ and $p(n,j)=q_n$. Let $\mathcal I$ consist of those subsets of $D$ meeting each vertical fiber $\{n\}\times\mathbb N$ in a finite set, together with their unions with finitely many whole fibers and all subsets of such unions. This is an ideal, equivalently the sets with infinite sections at only finitely many indices. Every infinite subset of $D$ contains an infinite member of $\mathcal I$, by using a single infinite section or choosing one point from each of infinitely many nonempty sections.

Use as basic neighborhoods at $y\in Y$ the sets
$$
p^{-1}(U)\setminus A,\qquad y\in U\text{ open in the cube},\quad A\in\mathcal I.
$$
These sets and the isolated singletons form a base by the ideal property. They induce the original topology on $Y$, which is closed. Each member of $\mathcal I$ is clopen by construction. Every basic neighborhood at a point of $Y$ meets $D$, since infinitely many whole fibers are present before deleting $A$, and only finitely many can be removed entirely. Hence $D$ is dense.

The space is Hausdorff by the cube coordinates on $Y$ and the clopen singletons on $D$. It is regular since one may shrink $U$ to an open neighborhood with closure in $U$, keeping the same deletion $A$. Indeed $p$ is continuous and $X\setminus A$ is closed, so the closure of the smaller neighborhood lies in the original one. Isolated points have clopen singletons.

Every subspace is Lindelöf by first covering its part in $Y$ with countably many members and then covering the remaining countably many points. Consequently $X$ is perfectly normal. Here are details. For disjoint closed $F,G$, choose countably many open $U_n$ covering $F$ with closures missing $G$ by regularity and Lindelöfness, and likewise $V_n$ covering $G$ with closures missing $F$. Pad with empty sets as necessary. The unions of $U_n\setminus\bigcup_{i\le n}\overline{V_i}$ and of $V_n\setminus\bigcup_{i\le n}\overline{U_i}$ are disjoint open neighborhoods. Every open set is covered by countably many open sets whose closures lie inside it by the same shrinking argument, hence is $F_\sigma$.

Every infinite subset of $X$ contains an infinite closed discrete subset. If it meets $Y$ infinitely, take a countably infinite subset there and use closedness of $Y$. Otherwise take an infinite member of $\mathcal I$ inside its part in $D$. An infinite closed discrete subset cannot lie in a compact set since it would itself be compact. Thus $X$ is anticompact.

For any neighborhood assignment, countably many assigned neighborhoods centered in $Y$ suffice to cover $Y$. Their centers form a closed discrete subset of $X$. The complement of the union of these neighborhoods is closed and contained in $D$, hence closed discrete as well. The union of these two closed discrete sets is closed discrete (each of its subsets is a union of two closed sets), and the assigned neighborhoods at its points cover $X$. This proves the D-space condition.

Finally $X$ is uncountable and its isolated points are exactly $D$ by density and the neighborhood description. Every homeomorphism carries $D$ onto itself, so it cannot carry $D$ onto $D\cup\{y_0\}$. Both sets are countable dense, giving the required failure of countable dense homogeneity.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
