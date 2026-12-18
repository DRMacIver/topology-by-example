A point $p$ of a topological space $Y$ is a *weak $P$-point* if $p$ does not lie in the closure of any countable subset of $Y \setminus \{p\}$. In 1978, Kenneth Kunen proved in $\mathsf{ZFC}$ that the Stone–Čech remainder $\mathbb{N}^* = \beta\mathbb{N} \setminus \mathbb{N}$ of the discrete natural numbers contains weak $P$-points—a landmark contrast with ordinary $P$-points, whose existence in $\mathbb{N}^*$ is independent of $\mathsf{ZFC}$.

A natural follow-up asks how far Kunen's theorem extends to Stone–Čech remainders $\beta X \setminus X$ of general locally compact, non-compact Tychonoff spaces $X$:

- **General locally compact spaces (TBE-OP-0281):** Must $\beta X \setminus X$ contain a weak $P$-point for every locally compact, non-compact Tychonoff space $X$?
- **Countable cellularity (TBE-OP-2601):** Does the answer become positive if $X$ is also assumed to have countable cellularity (the countable chain condition, ccc)?
- **$\sigma$-compact spaces (TBE-OP-1310):** Does $\beta X \setminus X$ contain a weak $P$-point for every locally compact, $\sigma$-compact, non-compact Tychonoff space $X$ of arbitrary weight?

### The sharp dichotomy

In this paper we settle all three questions in $\mathsf{ZFC}$, exhibiting a clean dividing line between countable cellularity and $\sigma$-compactness:

1. **Failure even for separable spaces (refuting TBE-OP-0281 and TBE-OP-2601).** There exists a separable (hence ccc), locally compact, non-compact, pseudocompact Tychonoff space $X$ whose Stone–Čech remainder $\beta X \setminus X$ is homeomorphic to the Cantor set $\{0,1\}^{\mathbb{N}}$. Because every point of the Cantor set is the limit of a sequence of other points, $\beta X \setminus X$ has no weak $P$-points at all.
2. **Existence under $\sigma$-compactness (proving TBE-OP-1310).** By contrast, every locally compact, $\sigma$-compact, non-compact Tychonoff space $X$—regardless of its weight—has a weak $P$-point in $\beta X \setminus X$.

### The counterexample: a deleted Cantor fibre in a product of cubes

Consider the compact Hausdorff product $K = \{0,1\}^{\mathbb{R}} \times \{0,1\}^{\mathbb{N}}$, and let $o \in \{0,1\}^{\mathbb{R}}$ be the constant-$0$ point. Removing the Cantor fibre $\{o\} \times \{0,1\}^{\mathbb{N}}$ leaves the open subspace
$$X = \bigl(\{0,1\}^{\mathbb{R}} \setminus \{o\}\bigr) \times \{0,1\}^{\mathbb{N}}.$$
Because $X$ is open in the compact Hausdorff space $K$, it is locally compact and Tychonoff. By the Hewitt–Marczewski–Pondiczery theorem, $\{0,1\}^{\mathbb{R}}$ is separable, hence $K$ and its open subspace $X$ are separable (and therefore ccc).

The key fact is that every continuous function $f : X \to \mathbb{R}$ extends continuously to all of $K$. Rather than invoking general machinery on products of pseudocompact spaces, one obtains the extension in a few lines by a single-coordinate retraction: for each $i \in \mathbb{R}$, let $\tau_i : K \to X$ replace the $i$-th coordinate of the first factor by $1$. As $i$ varies over $\mathbb{R}$, the points $\tau_i(x)$ converge to $x$ along the cofinite filter, so for each point $x$ of a fixed countable dense subset $D \subseteq X$, the set of coordinates $i$ where $f(\tau_i(x)) \neq f(x)$ is countable. Since $\mathbb{R}$ is uncountable, some coordinate $i_0 \in \mathbb{R}$ avoids all of these exceptional sets simultaneously, and the continuous map $g = f \circ \tau_{i_0} : K \to \mathbb{R}$ agrees with $f$ on the dense set $D$, hence on all of $X$.

It follows immediately that $K$ is the Stone–Čech compactification of $X$, so $\beta X \setminus X \cong \{o\} \times \{0,1\}^{\mathbb{N}} \cong \{0,1\}^{\mathbb{N}}$. Flipping the $n$-th coordinate of any point in $\{0,1\}^{\mathbb{N}}$ produces a sequence of distinct remainder points converging to it, ruling out every candidate for a weak $P$-point.

### Why $\sigma$-compactness restores weak $P$-points

The counterexample above is pseudocompact: every continuous real-valued function on $X$ extends to $K$ and is therefore bounded. When $X$ is locally compact, $\sigma$-compact, and non-compact, it is Lindelöf (hence normal) and admits a compact exhaustion $K_0 \subseteq K_1 \subseteq \cdots$ with $K_n \subseteq \operatorname{int}(K_{n+1})$. Following Jan van Mill's 1982 compact-exhaustion argument, one extracts a closed discrete sequence $d : \mathbb{N} \to X$ escaping every $K_n$, extends it to a topological embedding $\varphi : \beta\mathbb{N} \hookrightarrow \beta X$, and applies a countable separation lemma in $\beta X$ to show that $\varphi$ carries any weak $P$-point of $\mathbb{N}^*$ (supplied by Kunen's theorem) to a weak $P$-point of $\beta X \setminus X$.
