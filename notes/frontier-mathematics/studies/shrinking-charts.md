# Shrinking covers in half-space charts

[Longer arguments](README.md) · [Earlier notes on E084](../arguments/manifolds.md#e084)

**Partial results.** Two approaches to shrinking, including a Type I exhaustion argument with an extra extent hypothesis.

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Locally a Euclidean half-space](../../../content/properties/locally-euclidean-half-space.md)

**Excluded**  [Shrinking](../../../content/properties/shrinking.md)

## Review of the argument

Restricted shrinking results only. The general question remains undecided.

## Working argument

### Question 04

I have a reduction to point-countable covers and an exclusion result for a class of nonmetrizable manifolds. I do not settle existence in general.

Each space in the question is locally second countable, locally compact and locally connected by the chart condition. It is $T_1$ since each point distinct from a specified point has an open chart from which one can delete the specified point. Two disjoint closed sets form a discrete family, so collectionwise normality implies normality and hence here Hausdorffness. Components are open and closed. A cover can be shrunk separately on every component and the results united index by index, since closure is computed componentwise.

In a normal space it suffices to obtain a closed refinement indexed by the original cover and covering the space. Indeed each closed member can be expanded to an open neighborhood with closure in the corresponding open set by normality. Also, if a cover restricted to a closed subspace has a closed refinement there, those same sets are closed in the ambient space.

#### Reduction

Let $X$ be a locally compact normal Hausdorff first countable space covered by at most $\aleph_1$ compact sets. Let $(U_i)_{i\in I}$ be any open cover. Put
$$
I(x)=\{i:x\in U_i\},\qquad Z=\{x:I(x)\text{ is countable}\}.
$$
Then $Z$ is closed. Indeed if $x_n\in Z$ tends to $x$, every $i\in I(x)$ belongs to $I(x_n)$ eventually, so $I(x)$ is countable. First countability suffices to test closure this way.

**The cover shrinks if and only if its restriction to $Z$ shrinks.** Necessity follows by restriction. For sufficiency take closed sets $F_i\subseteq Z\cap U_i$ covering $Z$ and expand them to open $V_i$ in $X$ with $\overline{V_i}\subseteq U_i$. Write $D=X\setminus\bigcup_i V_i$. This is closed, so by intersecting with the given compact sets we may write $D=\bigcup_{\alpha<\omega_1}K_\alpha$ with compact $K_\alpha$, allowing empty sets. Every point of $D$ has uncountably many choices. At stage $\alpha$ only countably many indices have been used at preceding stages of this recursion. The remaining sets still cover $K_\alpha$, so choose a finite subcover from them. Shrink this finite cover to a closed cover of $K_\alpha$ by normality, and mark these indices used. The finite shrinking follows for example by successively replacing each open set by a smaller open neighborhood of the closed set missed by the others, with closure in the old set, always preserving coverage. The resulting closed pieces $P_i$ are closed in $X$, and each index gets at most one piece throughout the recursion. Taking unused pieces empty, $\overline{V_i}\cup P_i$ is the required closed refinement.

In particular any counterexample of this size has a closed subspace with a nonshrinking point-countable open cover. This subspace remains locally compact, locally second countable and collectionwise normal, though it need not have half-space charts.

#### An exclusion result

Suppose in addition that $X$ is a countable union of countably compact subspaces. Then $X$ is shrinking.

To see this, $Z$ is likewise a countable union of countably compact subspaces, by closedness. Every point-countable open cover of a countably compact $T_1$ space has a finite subcover. Otherwise it has no countable subcover, and one may choose successively points outside all cover members containing any earlier chosen point. This gives an infinite sequence of distinct points with no accumulation point, since each cover member contains at most one of them.

Thus the restricted cover on $Z$ has a countable subcover, say $O_1,O_2,\ldots$ (the empty and finite cases are immediate). Write $Z=\bigcup_n C_n$ with $C_n$ increasing countably compact, using finite unions. Each $C_n$ is closed in $Z$ since in a first countable Hausdorff space a sequence from a countably compact subspace cannot converge outside it. Choose increasing integers $m_n$ so $G_n=\bigcup_{j\le m_n}O_j$ contains $C_n$. Starting with $D_0=\varnothing$, use normality in $Z$ to choose closed $D_n$ with
$$
C_n\cup D_{n-1}\subseteq\operatorname{int}_Z D_n\subseteq D_n\subseteq G_n.
$$
The closed bands $D_n\setminus\operatorname{int}_Z D_{n-1}$ cover $Z$ and are locally finite since each point belongs to some $\operatorname{int}_Z D_k$ and this misses all bands after $k$. On each band shrink the finite cover by the first $m_n$ sets to a closed cover. Uniting the pieces for each index preserves closedness by local finiteness. This proves shrinking on $Z$ and hence on $X$.

This excludes, for instance, any normal manifold exhausted by an increasing $\omega_1$-sequence of compact sets. Such a space is countably compact because every countable subset is contained in one stage. The exclusion also covers countably many such subspaces together, under the same ambient hypotheses.

#### Scope of the size assumption

For a connected manifold as in the question, at most $2^{\aleph_0}$ compact sets suffice. Start with an open chart and at each successor stage add a relatively compact open chart around every point of the closure of the current open set. Take unions at limits. Up to and including stage $\omega_1$ the cardinality stays at most continuum, since every closure point is a limit of a sequence, limits are unique, and charts have cardinality at most continuum. At stage $\omega_1$ the union is closed by first countability and regularity of $\omega_1$, so connectedness gives the claim, taking the initial chart relatively compact too. Thus under CH the reduction applies componentwise without any extra size hypothesis.

The same size bound of $\aleph_1$ compact sets holds without CH if closures of separable subspaces are Lindelöf. At each countable stage the open union is then separable and only countably many relatively compact charts are needed to cover its closure. Collectionwise normality does show that a separable closed subspace has only countable closed discrete subsets, by disjoint open expansions and separability. This alone does not supply the Lindelöf step in the argument.

The remaining obstacle even with the size assumption is to treat the point-countable cover on $Z$ when $Z$ has no countable decomposition into countably compact pieces. The choice of fresh indices on the complementary closed set cannot be repeated there, and the chart hypothesis alone gives no such decomposition in this argument.

## An exhaustion argument

The extra hypotheses matter. The Type I exhaustion argument assumes that every countable open cover shrinks and that there is no uncountable closed discrete subspace. It applies to the countably compact case under the exhaustion hypothesis. Collectionwise normality by itself allows large closed discrete subspaces.

I have a partial obstruction. In particular, a countably compact manifold admitting a Type I exhaustion cannot be an example.

**Claim.** Let $X$ be a normal $T_1$ space with an increasing open cover $(X_\alpha)_{\alpha<\omega_1}$ such that each $\overline{X_\alpha}$ is Lindelöf and lies in $X_{\alpha+1}$. Suppose $X$ has no uncountable closed discrete subspace and every countable open cover shrinks. Then every open cover shrinks.

The exhaustion in the claim is the usual Type I condition. We can assume continuity at limits by replacing each limit term by the union of the preceding terms. Its closure is a closed subset of the old Lindelöf closure.

**Proof.** An arbitrary open cover has a subcover of size at most $\aleph_1$ by taking countable subcovers on the closures in the exhaustion. Unused members can be assigned the empty set. We need only consider a subcover $(U_\xi)_{\xi<\omega_1}$ of distinct sets. Put

$$
B=X\setminus\bigcup_{\xi<\omega_1}(U_\xi\cap X_{\xi+1}).
$$

Thus membership in $U_\xi$ for a point of $B$ forces that point to be outside $X_{\xi+1}$.

I first show that countably many $U_\xi$ cover $B$. Otherwise choose ordinals $\gamma_\beta$ and points $x_\beta$ by recursion for $\beta<\omega_1$. At each step choose $\gamma_\beta$ strictly above all preceding ordinals with all preceding points in $X_{\gamma_\beta}$, and choose

$$
x_\beta\in B\setminus\bigcup_{\xi<\gamma_\beta}U_\xi .
$$

The points are distinct since every preceding point belongs to $B\cap X_{\gamma_\beta}$ and hence can be covered only by indices below $\gamma_\beta$.

In fact these points form a closed discrete set. If $p$ is an accumulation point, choose the least ordinal $\delta\le\omega_1$ for which $p$ is an accumulation point of $\{x_\beta:\beta<\delta\}$. It is a limit by $T_1$ and is countable since a neighborhood $U_\xi$ of $p$ misses the sequence once $\gamma_\beta>\xi$. Put $\lambda=\sup_{\beta<\delta}\gamma_\beta$. For $\xi<\lambda$ the set $U_\xi$ misses a final segment of the sequence up to $\delta$, so cannot contain $p$ by minimality of $\delta$. For $\xi\ge\lambda$, all the points up to but excluding $\delta$ belong to $B\cap X_\lambda$, so $U_\xi$ misses all of them. This contradicts the cover property and proves the assertion.

Shrink the countable cover consisting of the selected $U_\xi$ together with $X\setminus B$. Keep only the open sets assigned to the selected indices, and let $R$ be the closed complement of their union. Thus $R$ misses $B$. In particular, for every $\alpha$ the sets $U_\xi$ with $\xi\ge\alpha$ cover $R\setminus X_\alpha$, since a point there lies in some $U_\xi\cap X_{\xi+1}$.

We can start the exhaustion with $X_0=\varnothing$. Choose a strictly increasing continuous sequence $(a_\eta)_{\eta<\omega_1}$ of countable ordinals starting with $0$. As soon as $a_\eta,a_{\eta+1}$ are known, cover the closed Lindelöf set

$$
D_\eta= R\cap(\overline{X_{a_{\eta+1}}}\setminus X_{a_\eta})
$$

by countably many $U_\xi$ with $\xi\ge a_\eta$. Take $a_{\eta+2}$ above all these indices and $a_{\eta+1}$. At the successor of a limit, or at the first successor, simply advance one ordinal. This recursion is possible since all indices used at a step are countable. For each $\eta$ shrink its countable cover together with $X\setminus D_\eta$ and keep only the open sets corresponding to the selected $U_\xi$. These cover $D_\eta$. The $D_\eta$ together cover $R$, by continuity and cofinality of the exhaustion along $a_\eta$.

Every index $\xi$ is used in at most two of these steps because step $\eta$ uses only $[a_\eta,a_{\eta+2})$. Taking the union of the open sets assigned to each $\xi$, including its possible initial use to cover $B$, therefore preserves the closure inclusion by finiteness. This proves the claim.

**Application and limitation.** Local Euclidean half-space charts imply $T_1$, since a point can be excluded from a chart neighborhood of any other point. Collectionwise normality implies normality by applying it to two disjoint closed sets, which form a discrete family. In the countably compact case there is no infinite closed discrete subspace, and countable covers have finite subcovers. Finite open covers shrink by successively replacing each member by an open neighborhood of the closed set missed by the other current members, with closure inside the member being replaced. Thus the claim applies in particular to every countably compact Type I space in the question.

The hypotheses in the question supply disjoint open neighborhoods for the closed discrete family encountered in the argument, but that alone does not contradict its existence. I have no way to use those neighborhoods to shrink the cover on all of $B$ in general. I have also not established the exhaustion or countable shrinking hypotheses for arbitrary collectionwise normal manifolds. The general existence question remains unresolved by this argument.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
