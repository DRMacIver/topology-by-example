---
name: Selection bounds for small spaces
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.small_selection_bounds
references:
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
- source: tsaban-2017-selection
  locator: Lemmas 1.4 and 2.7
---
## Statement

Let $X$ be a [second countable](../properties/second-countable.md) space.
For the [cardinals](bounding-dominating-splitting-numbers.md) $\mathfrak{b}, \mathfrak{d}$ and the [selection properties](selection-principles.md),
$$
\begin{aligned}
|X| < \mathfrak{b} &\Longrightarrow
\text{$X$ is Hurewicz and satisfies } S_1(\Gamma, \Gamma),\\
|X| < \mathfrak{d} &\Longrightarrow
\text{$X$ is Menger and satisfies } S_1(\Gamma, \Omega)
\text{ and } S_{\mathrm{fin}}(\Omega, \Omega).
\end{aligned}
$$

## Proof

If $X$ is empty, every open cover of $X$ has the empty finite subcover (so Hurewicz holds vacuously, and Menger holds by selecting $\mathcal{F}_n = \emptyset$ for every $n$), while $X$ has no proper subsets and therefore no [covers](gamma-and-omega-covers.md) in $\Omega$ or $\Gamma$ (so the remaining three properties hold vacuously). Assume now that $X$ is nonempty. Because $X$ is second countable, it is [Lindelöf](second-countable-implies-lindelof.md).

*Hurewicz ($|X| < \mathfrak{b}$) and Menger ($|X| < \mathfrak{d}$).* Let $(\mathcal{U}_n)_{n \in \mathbb{N}}$ be a sequence of open covers of $X$. Since $X$ is nonempty and Lindelöf, each $\mathcal{U}_n$ has a nonempty countable subcover, which we enumerate (repeating entries if finite) as $(U_{n,m})_{m \in \mathbb{N}}$. For each $x \in X$, define $f_x : \mathbb{N} \to \mathbb{N}$ by choosing $f_x(n)$ with $x \in U_{n, f_x(n)}$.

If $|X| < \mathfrak{b}$, the family $\{f_x : x \in X\}$ has size less than $\mathfrak{b}$, so there is $g : \mathbb{N} \to \mathbb{N}$ such that $f_x(n) \le g(n)$ for all sufficiently large $n$, for every $x \in X$. Letting $\mathcal{F}_n = \{U_{n,m} : m \le g(n)\}$, every $x \in X$ belongs to $\bigcup \mathcal{F}_n$ for all sufficiently large $n$. When no $\mathcal{U}_n$ has a finite subcover, each union $\bigcup \mathcal{F}_n$ is proper, and the argument in [$\sigma$-compact spaces are Hurewicz](sigma-compact-hurewicz.md) shows that $\{\bigcup \mathcal{F}_n : n \in \mathbb{N}\}$ is an open $\gamma$-cover. Thus $X$ is Hurewicz.

If $|X| < \mathfrak{d}$, the family $\{f_x : x \in X\}$ is not dominating, so there is $g : \mathbb{N} \to \mathbb{N}$ such that for every $x \in X$ there exists $n \in \mathbb{N}$ with $f_x(n) \le g(n)$. Setting $\mathcal{F}_n = \{U_{n,m} : m \le g(n)\}$, each $x \in X$ lies in $U_{n, f_x(n)} \in \mathcal{F}_n$ for some $n$, so $\bigcup_{n \in \mathbb{N}} \mathcal{F}_n$ covers $X$. Thus $X$ is Menger.

*$S_1(\Gamma, \Gamma)$ ($|X| < \mathfrak{b}$) and $S_1(\Gamma, \Omega)$ ($|X| < \mathfrak{d}$).* Let $(\mathcal{U}_n)_{n \in \mathbb{N}}$ be a sequence of open $\gamma$-covers of $X$. (If $X$ is finite, no $\omega$-cover or $\gamma$-cover exists because any $\omega$-cover would have to contain $X$ itself as a proper subset; thus we may assume $X$ is infinite.) Because each $\mathcal{U}_n$ is infinite, choose a sequence $(U_{n,m})_{m \in \mathbb{N}}$ of pairwise distinct members of $\mathcal{U}_n$.

For each $x \in X$ and $n \in \mathbb{N}$, only finitely many members of $\mathcal{U}_n$ omit $x$, so there is a threshold $f_x(n) \in \mathbb{N}$ such that $x \in U_{n,m}$ for all $m \ge f_x(n)$. If $|X| < \mathfrak{b}$, pick $g : \mathbb{N} \to \mathbb{N}$ eventually dominating every $f_x$. Then each $x \in X$ belongs to $U_{n, g(n)}$ for all sufficiently large $n$, and each $U_{n, g(n)}$ is a proper open set; as in [$\sigma$-compact spaces are Hurewicz](sigma-compact-hurewicz.md), $\{U_{n, g(n)} : n \in \mathbb{N}\}$ is an open $\gamma$-cover.

For $S_1(\Gamma, \Omega)$ when $|X| < \mathfrak{d}$, the collection $[X]^{<\omega}$ of finite subsets of the infinite set $X$ also has cardinality $|X| < \mathfrak{d}$. For each $F \in [X]^{<\omega}$, put $f_F(n) = \max_{x \in F} f_x(n)$ (with $f_\emptyset(n) = 0$), so $F \subseteq U_{n,m}$ for all $m \ge f_F(n)$. Choose $g : \mathbb{N} \to \mathbb{N}$ not eventually below any $f_F$. Then for every finite $F \subseteq X$ there is $n \in \mathbb{N}$ with $f_F(n) \le g(n)$, giving $F \subseteq U_{n, g(n)}$. Thus $\{U_{n, g(n)} : n \in \mathbb{N}\}$ is an open $\omega$-cover.

*$S_{\mathrm{fin}}(\Omega, \Omega)$ ($|X| < \mathfrak{d}$).* As above, we may assume $X$ is infinite. Every open $\omega$-cover $\mathcal{U}$ of $X$ has a countable $\omega$-subcover: for each $k \ge 1$, the product $X^k$ is second countable and hence Lindelöf, and $\{U^k : U \in \mathcal{U}\}$ is an open cover of $X^k$; taking a countable subcover for each $k \ge 1$ and forming the union of the corresponding subfamilies of $\mathcal{U}$ gives a countable $\omega$-subcover.

Given a sequence $(\mathcal{U}_n)_{n \in \mathbb{N}}$ of open $\omega$-covers of $X$, enumerate a countable $\omega$-subcover of each $\mathcal{U}_n$ as $(U_{n,m})_{m \in \mathbb{N}}$. For each finite $F \subseteq X$, let $f_F(n)$ be an index with $F \subseteq U_{n, f_F(n)}$. Since $|[X]^{<\omega}| = |X| < \mathfrak{d}$, choose $g : \mathbb{N} \to \mathbb{N}$ such that for every finite $F \subseteq X$ there exists $n \in \mathbb{N}$ with $f_F(n) \le g(n)$. Setting $\mathcal{F}_n = \{U_{n,m} : m \le g(n)\}$, every finite subset $F \subseteq X$ is contained in $U_{n, f_F(n)} \in \mathcal{F}_n$ for some $n$, so $\bigcup_{n \in \mathbb{N}} \mathcal{F}_n$ is an open $\omega$-cover. $\blacksquare$
