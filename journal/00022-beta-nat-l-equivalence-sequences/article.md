Two Tychonoff spaces $X$ and $Y$ are called *$l$-equivalent* if their spaces of continuous real-valued functions $C_p(X)$ and $C_p(Y)$, endowed with the topology of pointwise convergence, are linearly homeomorphic. A fundamental question in $C_p$-theory, originating with A. V. Arhangel'skii in *Open Problems in Topology* (1990, Problem 25) and recorded in V. V. Tkachuk's *A $C_p$-Theory Problem Book: Functional Equivalencies* (2016, Open Problem 4.4.12; TBE-OP-0446), asks:

- **TBE-OP-0446:** Is every infinite compact Hausdorff space $l$-equivalent to some compact Hausdorff space containing a nontrivial convergent sequence?

The companion question for $t$-equivalence—where $C_p(X)$ and $C_p(Y)$ are merely required to be homeomorphic, without linearity (TBE-OP-2717)—remains open. For $l$-equivalence, however, the Stone–Čech compactification $\beta\mathbb{N}$ of the discrete natural numbers provides an immediate obstruction.

### The main result

In this paper we give a self-contained proof in $\mathsf{ZFC}$ that **$\beta\mathbb{N}$ is not $l$-equivalent to any compact Hausdorff space containing a nontrivial convergent sequence.**

In particular, not every infinite compact Hausdorff space is $l$-equivalent to a compact Hausdorff space with a nontrivial convergent sequence, answering TBE-OP-0446 in the negative.

### How the proof works

From the perspective of Banach space theory and $C_p$-theory, the obstruction is classical: $C(\beta\mathbb{N}) \cong \ell_\infty$ is a Grothendieck space (Grothendieck 1953) in which $c_0$ is not complemented (Phillips 1940), and $C_p(\beta\mathbb{N})$ fails the Josefson–Nissenzweig property (Banakh, Kąkol, and Śliwa 2019), whereas any compact Hausdorff space $Y$ with a nontrivial convergent sequence produces a complemented copy of $c_0$ in $C(Y)$. Rather than importing general Grothendieck-space machinery, our proof combines three elementary ingredients directly from first principles:

1. **Supremum-norm bounds and finite-support dependence.** If $S : C_p(\beta\mathbb{N}) \to C_p(Y)$ is a linear homeomorphism with inverse $T$, then the closed graph theorem shows that both $S$ and $T$ are bounded operators with respect to the supremum norms on $C(\beta\mathbb{N})$ and $C(Y)$. Moreover, by continuity of $T$ for the pointwise topology, each evaluation $f \mapsto T(f)(m)$ at a point $m \in \mathbb{N}$ depends only on the values of $f$ on a finite subset of $Y$.
2. **Disjoint bump functions along a convergent sequence.** Given an injective sequence $(s_n)$ in $Y$ converging to a point $y \notin \{s_n : n \in \mathbb{N}\}$, the Tietze extension theorem extends the continuous map sending $s_n \mapsto 4 \cdot 2^{-n}$ and $y \mapsto 0$ on the compact subspace $\{s_n : n \in \mathbb{N}\} \cup \{y\}$ to all of $Y$. Composing with rescaled tent functions produces continuous functions $\psi_k : Y \to [0, 1]$ with pairwise disjoint nonvanishing sets, $\psi_k(s_k) = 1$, and $\psi_k(y) = 0$. Setting $u_k = T(\psi_k)$ and $\lambda_n(g) = S(g)(s_n) - S(g)(y)$ yields a uniformly bounded, point-finite biorthogonal system in $C(\beta\mathbb{N})$ whose functionals tend to zero pointwise.
3. **Whitley's almost disjoint family obstruction.** For each $A \subseteq \mathbb{N}$, the pointwise sum $m \mapsto \sum_{k \in A} u_k(m)$ is finite at every $m$ and uniformly bounded, so it extends uniquely to a continuous function $G_A \in C(\beta\mathbb{N})$. Each set function $\Theta_n(A) = \lambda_n(G_A) - \mathbf{1}_A(n)$ is bounded, finitely additive on disjoint sets, and vanishes on singletons, hence can be nonzero on only countably many members of an almost disjoint family of subsets of $\mathbb{N}$. Choosing a member $B$ of an uncountable almost disjoint family of infinite subsets of $\mathbb{N}$ on which every $\Theta_n$ vanishes yields $\lambda_n(G_B) = 1$ for all $n \in B$, contradicting $\lim_{n \to \infty} \lambda_n(G_B) = 0$.

No mathematical novelty is claimed for the underlying Banach-space obstruction; the contribution here is a self-contained, elementary presentation directly addressing the $l$-equivalence problem.
