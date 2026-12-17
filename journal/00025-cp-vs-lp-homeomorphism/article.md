For a Tychonoff space $X$, let $C_p(X)$ denote the space of continuous real-valued functions on $X$ endowed with the topology of pointwise convergence, and let $L_p(X)$ denote its continuous linear dual—the space of all continuous linear functionals on $C_p(X)$, equipped with the topology of pointwise convergence on $C_p(X)$. When $C_p(X)$ and $C_p(Y)$ are *linearly* homeomorphic, taking adjoints immediately produces a linear homeomorphism between $L_p(X)$ and $L_p(Y)$.

A natural question, attributed to A. V. Arhangel'skii and M. M. Choban (1989) and recorded as Open Problem 4.2.22 in V. V. Tkachuk's *A $C_p$-Theory Problem Book: Functional Equivalencies* (Vol. 4, 2016, p. 654; TBE-OP-0644), asks whether linearity can be dropped:

- **Open Problem 4.2.22 (TBE-OP-0644):** If $C_p(X)$ and $C_p(Y)$ are homeomorphic for Tychonoff spaces $X$ and $Y$, must their weak duals $L_p(X)$ and $L_p(Y)$ be homeomorphic?

(The companion converse question—whether $L_p(X) \cong L_p(Y)$ implies $C_p(X) \cong C_p(Y)$, Open Problem 4.2.23 / TBE-OP-0647—remains open.)

### The main result

In this paper we answer Open Problem 4.2.22 in the negative in $\mathsf{ZFC}$: **there exist countable zero-dimensional Tychonoff spaces $X$ and $Y$, each with a single non-isolated point, such that $C_p(X)$ and $C_p(Y)$ are homeomorphic while $L_p(X)$ and $L_p(Y)$ are not homeomorphic.**

In fact, the homeomorphism between $C_p(X)$ and $C_p(Y)$ is the restriction of a homeomorphism between the ambient product spaces $\mathbb{R}^X$ and $\mathbb{R}^Y$, so $X$ and $Y$ are even $at$-equivalent. The topological invariant that separates $L_p(X)$ from $L_p(Y)$ is *hemicompactness*: $L_p(X)$ admits a countable family of compact subsets containing every compact subset of $L_p(X)$, whereas $L_p(Y)$ does not.

### How the construction works

For any set $B$, we build a space $X_B$ with a single non-isolated point $\infty$, whose isolated points consist of a sequence of growing finite square grids $G_n = \{0, \dots, n\}^2$ ($n \in \mathbb{N}$) together with a copy of $B$. A subset $U \subseteq X_B$ containing $\infty$ is open if and only if there is a uniform bound $M$ such that $U$ omits at most $M$ points from each sufficiently late grid $G_n$, and $U$ omits only finitely many points of $B$. Our two counterexample spaces are $X = X_\emptyset$ and $Y = X_{\mathbb{N}}$, which differ only by adjoining a single nontrivial sequence converging to $\infty$.

The proof proceeds in three self-contained steps:

1. **A nonlinear homeomorphism $C_p(X) \cong C_p(Y)$.** For any function $f : X_B \to \mathbb{R}$, summarize the $n$-th square grid by the minimax aggregate
   $$s_n(f) = \min_{0 \le i \le n} \max_{0 \le j \le n} f(n, (i, j)).$$
   Because any open neighbourhood of $\infty$ omits at most $M$ points from each late grid $G_n$, once $n \ge M$ the pigeonhole principle guarantees both a full row and a full column inside the neighbourhood, forcing $s_n(f) \to f(\infty)$ for every continuous $f$. Combining the grid scores $(s_n(f))_{n \in \mathbb{N}}$ with the extra-sequence values $(f(b))_{b \in B}$ gives a single sequence converging to $f(\infty)$ along the cofinite filter on $\mathbb{N} \sqcup B$. Given any bijection $e : \mathbb{N} \sqcup \mathbb{N} \to \mathbb{N} \sqcup \emptyset$, we shift each grid $G_n$ uniformly so that its minimax score becomes the permuted value, and place the remaining values onto the extra sequence of $Y$. Because minimax aggregates are shift-equivariant, this defines a homeomorphism $\mathbb{R}^X \cong \mathbb{R}^Y$ that restricts to a homeomorphism $C_p(X) \cong C_p(Y)$.
2. **$L_p(X)$ is hemicompact.** Given any compact set $H \subseteq L_p(X)$ and any transversal selecting one point $s_n \in G_n$ from each grid, prescribing arbitrary real values on the transversal defines a continuous embedding $\mathbb{R}^{\mathbb{N}} \to C_p(X)$ (since at most one point per grid is modified). Applying the Baire category theorem to $\mathbb{R}^{\mathbb{N}}$ shows that every functional in $H$ vanishes on the point indicators of all sufficiently late grids. Consequently, every functional in $H$ is a linear combination of evaluations at $\infty$ and at the finitely many points of the first $m$ grids, with uniformly bounded coefficients—placing $H$ inside the continuous image of a compact finite-dimensional cube.
3. **$L_p(Y)$ is not hemicompact.** Along the extra convergent sequence $(e_i)_{i \in \mathbb{N}}$ in $Y$, consider the scaled finite sums of point evaluations
   $$P_{k, m}(f) = \frac{1}{k + 1} \sum_{i = 0}^{m - 1} 2^{-i} f(e_i).$$
   No continuous linear functional on $C_p(Y)$ can match all tail weights $\frac{1}{k+1} 2^{-i}$ on the indicators $\delta_{e_i}$, because rescaled indicators $(k+1) 2^i \delta_{e_i}$ converge pointwise to $0$. By compactness, for every compact set $H_k \subseteq L_p(Y)$ there exists $m(k)$ with $P_{k, m(k)} \notin H_k$. Yet because every continuous function on $Y$ is bounded on $(e_i)$, the sequence $(P_{k, m(k)})_{k \in \mathbb{N}}$ converges to $0$ in $L_p(Y)$, so $\{0\} \cup \{P_{k, m(k)} : k \in \mathbb{N}\}$ is a compact subset of $L_p(Y)$ escaping every $H_k$.

This aligns with E. A. Reznichenko's characterization (October 2026) that $L_p(Z)$ is hemicompact if and only if $Z$ is countable and every compact subset of $Z$ is finite—here $X$ has only finite compact subsets while $Y$ contains an infinite convergent sequence.
