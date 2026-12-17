Every first-countable Hausdorff topological group is metrizable by the Birkhoff–Kakutani theorem, so a non-metrizable first-countable space can embed in a topological group only when the ambient group drops first-countability. A natural next step is to ask whether first-countable spaces always embed into topological groups that retain sequential convergence properties—namely, sequential groups or Fréchet–Urysohn groups. Two open problems in the literature probe this boundary from complementary directions:

- **Hrušák and Shibakov, Question 20(c) (2023; TBE-OP-0891):** Does there exist in $\mathsf{ZFC}$ a first-countable regular $T_1$ space that does not embed into any sequential Hausdorff topological group?
- **Arhangel'skii and Tkachenko, Open Problem 4.7.1 (2008, general case; TBE-OP-0857):** Can every first-countable Tychonoff space be topologically embedded into a Fréchet–Urysohn Hausdorff topological group?

In this paper we present complete, self-contained $\mathsf{ZFC}$ answers to both questions using two distinct constructions—one governed by separation axioms, the other by convergence structure.

### Part I: A first-countable regular space outside every topological group

By Markov's theorem, every Tychonoff space embeds into a Hausdorff topological group. Conversely, every topological group is completely regular via its right uniformity, and complete regularity passes to subspaces. Thus any first-countable regular $T_1$ space that fails to be completely regular cannot embed into *any* topological group—sequential or otherwise.

Following F. B. Jones's double-corkscrew method, we restrict the Niemytzki plane to the subspace $Y = (\mathbb{R} \times \{0\}) \cup (\mathbb{Q} \times \mathbb{Q}_{>0})$, glue integer-indexed copies of $Y$ alternately along a Bernstein set $B \subseteq \mathbb{R}$ on the $x$-axis and its complement $\mathbb{R} \setminus B$, adjoin two ideal endpoints $-\infty$ and $+\infty$, and delete $-\infty$. The resulting space—the deleted rational Bernstein–Niemytzki corkscrew—is first-countable, separable, regular, and $T_1$. A Baire-category propagation argument on $Y$ forces every continuous real-valued function on the two-ended corkscrew to take the same value at $-\infty$ and $+\infty$, which prevents $+\infty$ from being separated by a continuous function from the closed set of non-positive levels after $-\infty$ is removed.

This settles the regular first-countable variant of Hrušák and Shibakov's Question 20(c) (TBE-OP-0891) as printed. Because the obstruction is failure of complete regularity, the Tychonoff (TBE-OP-11240) and normal (TBE-OP-11241) first-countable variants of the same question remain separate and open.

### Part II: A first-countable Tychonoff space outside every Fréchet–Urysohn group

Once complete regularity is assumed, Markov's theorem guarantees an embedding into a Hausdorff topological group, so any obstruction must use the convergence property of the ambient group. Here the canonical witness is the Mrówka–Isbell space $\Psi(\mathcal{A})$ of an infinite maximal almost-disjoint (MAD) family $\mathcal{A}$ on $\mathbb{N}$. Every $\Psi(\mathcal{A})$ is first-countable, locally compact, and zero-dimensional, hence Tychonoff.

We prove in $\mathsf{ZFC}$ that $\Psi(\mathcal{A})$ admits no topological embedding into any Hausdorff Fréchet–Urysohn topological group, refuting the general Tychonoff case of Open Problem 4.7.1 of Arhangel'skii and Tkachenko (TBE-OP-0857). The proof adapts Peter Nyikos's 1981 diagonal argument showing that Fréchet–Urysohn groups have Arhangel'skii's property $\alpha_4$:

1. **Translated tails.** Given an embedding $e : \Psi(\mathcal{A}) \to G$ into a Hausdorff Fréchet–Urysohn group, pick a sequence $(t_i)$ in $G \setminus \{1\}$ converging to $1$ and pairwise distinct members $A_i \in \mathcal{A}$. For each $i$, the translated tail $S_i = \{t_i e(p_{A_i})^{-1} e(n) : n \in A_i\} \setminus \{1\}$ has $t_i$ in its closure, yet $1 \notin \overline{S_i}$ because the image of the compact basic neighbourhood $\{p_{A_i}\} \cup A_i$ is closed in $G$.
2. **Diagonal convergence.** Since $t_i \to 1$, the identity lies in the closure of $\bigcup_i S_i$. The Fréchet–Urysohn property produces a sequence $g_j = t_{i_j} e(p_{A_{i_j}})^{-1} e(n_j) \to 1$ with $n_j \in A_{i_j}$. Because $1 \notin \overline{S_m}$ for every fixed $m$, the indices $i_j$ tend to infinity, forcing $e(p_{A_{i_j}})^{-1} e(n_j) \to 1$.
3. **Maximality contradiction.** Maximality of $\mathcal{A}$ guarantees that the sequence $(n_j)$ has a cluster point $x \in \Psi(\mathcal{A})$. Passing to an ultrafilter witnessing $n_j \to x$ forces $e(p_{A_{i_j}}) \to e(x)$ in $G$ and hence $p_{A_{i_j}} \to x$ in $\Psi(\mathcal{A})$, which is impossible because the attached points $\{p_A : A \in \mathcal{A}\}$ form a closed discrete set and the $A_{i_j}$ are eventually distinct from any fixed $A$.

The compact case of Open Problem 4.7.1—whether every first-countable compact Hausdorff space embeds into a Fréchet–Urysohn Hausdorff topological group—is not addressed by $\Psi(\mathcal{A})$, which is not compact.
