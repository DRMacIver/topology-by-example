Two Tychonoff spaces $X$ and $Y$ are called *$t$-equivalent* if their spaces of continuous real-valued functions $C_p(X)$ and $C_p(Y)$, endowed with the topology of pointwise convergence, are homeomorphic. A central theme of $C_p$-theory, initiated by A. V. Arhangel'skii, is to determine which topological and cardinal invariants of $X$ are remembered by $C_p(X)$—and, one level higher, by the iterated function space $C_p(C_p(X))$.

At the first level, the character of $C_p(X)$ equals $\max(|X|, \aleph_0)$ (for infinite $X$, the local weight at any point is $|X|$), so a homeomorphism $C_p(X) \cong C_p(Y)$ immediately forces $|X| = |Y|$ whenever either space is infinite. Passing to the second level $C_p(C_p(X))$ breaks this direct link: the cardinality of $C_p(X)$ can far exceed $|X|$—even for $X = \mathbb{N}$ one has $|C_p(\mathbb{N})| = \mathfrak{c}$—so the character of $C_p(C_p(X))$ no longer reads off $|X|$. Arhangel'skii asked whether $C_p(C_p(X))$ nonetheless remembers the cardinality of $X$. In Vladimir V. Tkachuk's *A $C_p$-Theory Problem Book*, two concrete forms of this question appear:

- **Vol. 1, Open Problem 4.6.7 (TBE-OP-0843):** If $C_p(C_p(X))$ is homeomorphic to $C_p(C_p(Y))$ for Tychonoff spaces $X$ and $Y$ and $Y$ is countable, must $X$ be countable?
- **Vol. 4, Open Problem 4.5.11 (TBE-OP-1475):** If $C_p(C_p(X))$ is homeomorphic to $C_p(C_p(Y))$ for Tychonoff spaces $X$ and $Y$ and $Y$ has infinite cardinality $\kappa$, must $X$ have cardinality $\kappa$?

### The main results

We answer both questions affirmatively in $\mathsf{ZFC}$ by establishing two general theorems for Tychonoff spaces $X$ and $Y$ with $C_p(C_p(X)) \cong C_p(C_p(Y))$:

1. **Infinite cardinality upper bound:** For every infinite cardinal $\kappa \ge \aleph_0$, if $|Y| \le \kappa$ then $|X| \le \kappa$. Taking $\kappa = \aleph_0$ settles TBE-OP-0843 directly.
2. **Preservation of finiteness:** $X$ is finite if and only if $Y$ is finite. Combining this with the upper bound in both directions shows that $|X| = |Y|$ whenever either space is infinite, settling TBE-OP-1475.

### How the proof works

The argument views a homeomorphism $e : C_p(B) \to C_p(A)$ between $C_p(C_p(Y))$ and $C_p(C_p(X))$ as a $t$-equivalence between the two first-level function spaces $A = C_p(X)$ and $B = C_p(Y)$, without assuming that $e$ preserves zero or linear structure.

1. **Finite-witness stratification.** Following the finite-coordinate method of Okunev and Krupski for $t$-equivalence, say that a subset $R \subseteq B$ is a $\delta$-witness for $a \in A$ if every $g \in C_p(B)$ with $|g(y)| < \delta$ on $R$ satisfies $|e(g)(a) - e(0_B)(a)| \le 1$. Continuity of $e$ guarantees that every point of $A$ has a finite witness at tolerance $1/(m+1)$ for some $m \in \mathbb{N}$. Grouping points of $A$ by $m$ and by the *minimum* cardinality $n$ of a finite $1/(m+1)$-witness decomposes $A$ into countably many strata $S_e(1/(m+1), n)$.
2. **Transferring character to each stratum.** A finite induction on the number of remaining witness coordinates shows that if $B$ has character at most $\kappa \ge \aleph_0$, then every stratum $S_e(\delta, n)$ has subspace character at most $\kappa$. When $B = C_p(Y)$ with $|Y| \le \kappa$, the standard rational-interval basic open sets give $\chi(C_p(Y)) \le \kappa$, so $C_p(X)$ is covered by countably many subspaces of character at most $\kappa$.
3. **Baire category on bounded continuous functions.** Pulling this countable cover back to the complete metric space $C_b(X)$ of bounded continuous functions with the uniform metric, the Baire category theorem produces a stratum $S_i$ whose pullback is dense in some uniform ball around a function $a \in S_i$. Because $X$ is Tychonoff, single-coordinate bumps of height $r$ can be approximated on any finite subset of $X$ without leaving that uniform ball; hence every single-coordinate perturbation $a[x \mapsto a(x) + r]$ lies in the closure of $S_i$ in $\mathbb{R}^X$. A local base of size at most $\kappa$ for $a$ in $S_i$ depends on at most $\kappa$ coordinates in total, and any coordinate $x \in X$ omitted from those basic open sets would allow a perturbation contradicting the local base. Thus $|X| \le \kappa$.
4. **Separating finite and infinite domains via $\sigma$-compactness.** Using the same finite-witness framework and ultrafilters, we give a self-contained proof of Okunev's theorem that $\sigma$-compactness transfers across any homeomorphism $C_p(B) \cong C_p(A)$. On the other hand, applying the same Baire-category spike lemma to a countable compact cover of $C_p(Y)$ yields a short proof of Velichko's theorem that $C_p(Y)$ is $\sigma$-compact only when $Y$ is finite. Since $C_p(X) = \mathbb{R}^X$ is $\sigma$-compact whenever $X$ is finite, finiteness of $X$ forces finiteness of $Y$.

### Open questions

Two natural questions arise directly from the finite-witness method: whether countability is still preserved by homeomorphisms of the third iterate $C_p(C_p(C_p(X))) \cong C_p(C_p(C_p(Y)))$ (TBE-OP-11255), where $\chi(C_p(C_p(Y)))$ already reaches $\mathfrak{c}$ for countable $Y$, and whether $C_p(C_p(X)) \cong C_p(C_p(Y))$ preserves compactness (TBE-OP-11256).
