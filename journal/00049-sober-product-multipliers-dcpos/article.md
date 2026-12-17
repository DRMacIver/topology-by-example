For a directed-complete partial order (dcpo) $P$, the Scott topology $\sigma(P)$ turns $P$ into a $T_0$ topological space $\Sigma P$ whose specialization order recovers the order on $P$. Sobriety of $\Sigma P$—meaning that every irreducible Scott-closed subset is a principal lower set—is one of the central topological properties in domain theory. Johnstone (1981) showed that not every dcpo has a sober Scott space, and Isbell (1982) refined this to a complete lattice.

When forming the product $P \times Q$ of two dcpos with the coordinatewise order, the Scott topology $\sigma(P \times Q)$ can be strictly finer than the product topology $\sigma(P) \times \sigma(Q)$. If $\Sigma P$ is core-compact, however, then $\Sigma(P \times Q) = \Sigma P \times \Sigma Q$ for every dcpo $Q$ (Gierz et al., 2003). Because the topological product of two sober spaces is always sober, every core-compact sober dcpo $P$ is a *sober-product multiplier*: $\Sigma(P \times Q)$ is sober for every sober dcpo $Q$.

In his 2022 survey in *Questions and Answers in General Topology*, D. Zhao raised two linked questions:

- **Problem 10 (TBE-OP-0221):** If $P$ and $Q$ are sober dcpos, must $\Sigma(P \times Q)$ be sober?
- **Problem 11 (TBE-OP-0811):** If $P$ is a sober dcpo such that $\Sigma(P \times Q)$ is sober for every sober dcpo $Q$, must $\Sigma P$ be core-compact?

H. Miao, X. Xi, X. Jia, Q. Li, and D. Zhao (2024; *J. London Math. Soc.* 2026) answered Problem 10 in the negative by constructing two sober dcpos whose coordinatewise product fails to be Scott-sober. That left Problem 11 wide open: does preserving sobriety in Scott products characterise core-compactness among sober dcpos?

### The main result

In this paper we answer Zhao's Problem 11 in the negative in $\mathsf{ZFC}$: **there exists a countable sober dcpo $P$ whose Scott space $\Sigma P$ is not core-compact, yet $\Sigma(P \times Q)$ is sober for every partially ordered set $Q$ with a sober Scott space (and in particular for every sober dcpo $Q$).**

The witness is remarkably simple: take countably many disjoint ascending $\mathbb{N}$-chains $C_m = \{(m, k) : k \in \mathbb{N}\}$ ($m \in \mathbb{N}$) and adjoin a single greatest element $\top$ above all of them. A subset of $P$ is Scott-open precisely when it is upward-closed and, if it contains $\top$, meets every chain $C_m$.

### How the proof works

It is straightforward to check that $P$ is a sober dcpo and that $\Sigma P$ fails to be core-compact: for any Scott-open neighbourhood $V$ of $\top$, choosing a point $(m, f(m)) \in V$ on each chain lets us build an increasing Scott-open cover of $P$ whose $N$-th member omits $(m, f(m))$ for all $m \ge N$, so no finite subcover can cover $V$.

The heart of the paper is showing that $\Sigma(P \times Q)$ is sober whenever $\Sigma Q$ is sober—without requiring $\Sigma(P \times Q)$ to coincide with the product topology $\Sigma P \times \Sigma Q$:

1. **Unattained suprema occur only at $\top$.** Every nonempty subset $D \subseteq P$ whose supremum $x$ is strictly below $\top$ must already contain $x$, because every point $(m, k)$ has only finitely many predecessors.
2. **A cutting lemma for Scott-closed sets.** Given any Scott-closed subset $F \subseteq P \times Q$ and any threshold $x \in P$, remove every point $(u, v) \in F$ with $x \le u$ *unless* its fibre contains the top point $(\top, v) \in F$. Because only $\top$ can be an unattained directed supremum in $P$, the resulting subset $K(F, x)$ remains Scott-closed in $P \times Q$.
3. **Irreducible Scott-closed sets are rectangles.** Let $F \subseteq P \times Q$ be irreducible and Scott-closed, and fix $a = (a_1, a_2)$ and $b = (b_1, b_2)$ in $F$. For any $z = (z_1, z_2) \in F$ with $(\top, z_2) \notin F$, the union of $K(F, z_1)$ and the horizontal strip $P \times F_{z_1}$ covers $F$; irreducibility eliminates $K(F, z_1)$ and forces $(z_1, b_2) \in F$. Hence $F$ is covered by the two Scott-closed strips $F^{b_2} \times Q$ and $P \times F_\top$, and a second application of irreducibility yields $(a_1, b_2) \in F$.
4. **Reduction to the factors.** Rectangularity implies that the projections $\pi_1(F)$ and $\pi_2(F)$ coincide with the slices $F^{a_2}$ and $F_{a_1}$, so both projections are Scott-closed and irreducible. Sobriety of $\Sigma P$ and $\Sigma Q$ makes them principal lower sets $\downarrow x$ and $\downarrow y$, and rectangularity again yields $F = \downarrow(x, y)$.

### Open questions

The cutting-lemma construction opens several natural questions about sober-product multipliers: whether the class of sober-product multiplier dcpos is closed under finite products (TBE-OP-11247), whether there exists a non-core-compact sober-product multiplier with no greatest element (TBE-OP-11248), and whether sober-product multipliers admit an intrinsic order-theoretic characterization.
