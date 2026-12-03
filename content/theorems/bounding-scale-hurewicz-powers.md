---
name: Finite powers of a bounding scale with finite sets
kind: general
status: lean
lean: TopologyByExample.ScaleSets.hurewicz_finite_power
references:
- source: tsaban-2017-selection
  locator: Theorem 2.15
- source: tsaban-zdomskyy-2010-scales
  locator: Lemma 2.5, Theorem 2.14 and §4
---
## Statement

Identify subsets of $\mathbb{N}$ with their characteristic functions in $2^{\mathbb{N}}$, writing $[\mathbb{N}]^{<\omega}$ for the set of finite subsets of $\mathbb{N}$. Let $(f_\alpha)_{\alpha < \mathfrak{b}}$ be a [$\mathfrak{b}$-scale](bounding-scales.md), and give
$$A = [\mathbb{N}]^{<\omega} \cup \{\operatorname{range}(f_\alpha) : \alpha < \mathfrak{b}\}$$
the subspace topology from $2^{\mathbb{N}}$. Then every finite power $A^k$ ($k \in \mathbb{N}$) is [Hurewicz](selection-principles.md).

## Proof

Every finite power $A^k$ is a subspace of $(2^{\mathbb{N}})^k$, hence zero-dimensional and second countable (in particular Lindelöf). By the [continuous-image characterisation of the Hurewicz property](selection-continuous-images.md), it suffices to prove by induction on $k$ that every continuous map $\Psi : A^k \to \mathbb{N}^{\mathbb{N}}$ has a $\le^*$-bounded image. For $k = 0$, the domain $A^0$ is a one-point space, so the image is a singleton and hence bounded. Now assume $k \ge 1$ and the result holds for $k - 1$.

*Control near the finite sets.* For each $n \in \mathbb{N}$, let $K_n \subseteq 2^{\mathbb{N}}$ consist of all subsets of $\mathbb{N}$ of size at most $n$. Its complement in $2^{\mathbb{N}}$ is open, because a subset having at least $n + 1$ elements stays of size at least $n + 1$ on a basic clopen cylinder fixing $n + 1$ of its elements. Hence $K_n$ is closed in the compact space $2^{\mathbb{N}}$, so $K_n^k \subseteq A^k$ is compact. The continuous function $x \mapsto \Psi(x)(n)$ is therefore bounded on $K_n^k$, say by $b_n \in \mathbb{N}$. The set $V_n = \{x \in A^k : \Psi(x)(n) \le b_n\}$ is open in $A^k$ and contains $K_n^k$, so $V_n = W_n \cap A^k$ for some open set $W_n \subseteq (2^{\mathbb{N}})^k$ containing $K_n^k$. Covering the compact set $K_n^k$ by finitely many basic clopen cylinders inside $W_n$ yields a single prefix length $m_n \in \mathbb{N}$ such that every tuple in $(2^{\mathbb{N}})^k$ agreeing on $[0, m_n)$ with a tuple in $K_n^k$ lies in $W_n$.

Set $g(n) = \max(m_n, b_n)$. If $x = (x_0, \dots, x_{k-1}) \in A^k$ satisfies $|x_i \cap [0, g(n))| \le n$ for every $i < k$, then the truncated tuple $y = (x_0 \cap [0, g(n)), \dots, x_{k-1} \cap [0, g(n)))$ belongs to $K_n^k$ and agrees with $x$ on $[0, g(n)) \supseteq [0, m_n)$, so $x \in W_n \cap A^k = V_n$ and hence
$$\bigl(\forall i < k,\ |x_i \cap [0, g(n))| \le n\bigr) \quad \Longrightarrow \quad \Psi(x)(n) \le b_n \le g(n).$$

*Bounding a common tail.* Replacing $\Psi(x)$ by the continuous majorant $n \mapsto n + \sum_{j \le n} \Psi(x)(j)$, we may assume that $\Psi(x)$ is strictly increasing for every $x \in A^k$. Since $(f_\alpha)_{\alpha < \mathfrak{b}}$ is unbounded for $\le^*$, choose $\alpha < \mathfrak{b}$ such that $J = \{n \in \mathbb{N} : g(n) < f_\alpha(n)\}$ is infinite. For any $\beta$ with $\alpha \le \beta < \mathfrak{b}$, we have $f_\alpha(n) \le f_\beta(n)$ for all sufficiently large $n$; at every sufficiently large $n \in J$, strict monotonicity of $f_\beta$ gives $f_\beta(j) \ge f_\beta(n) > g(n)$ for all $j \ge n$, so $\operatorname{range}(f_\beta) \cap [0, g(n)) \subseteq \{f_\beta(0), \dots, f_\beta(n - 1)\}$ has size at most $n$. Every finite set $F \in [\mathbb{N}]^{<\omega}$ also has $|F \cap [0, g(n))| \le |F| \le n$ for all sufficiently large $n$.

Consequently, for every tuple $x \in A^k$ whose coordinates all lie in $[\mathbb{N}]^{<\omega} \cup \{\operatorname{range}(f_\beta) : \alpha \le \beta < \mathfrak{b}\}$, we have $\Psi(x)(n) \le g(n)$ for all sufficiently large $n \in J$. Letting $r(n) = \min\{j \in J : j \ge n\}$, monotonicity of $\Psi(x)$ gives $\Psi(x)(n) \le \Psi(x)(r(n)) \le g(r(n))$ for all sufficiently large $n \in \mathbb{N}$. Thus $h = g \circ r$ eventually bounds the image of this tail subset.

*The remaining tuples.* Any tuple $x \in A^k$ outside that tail has some coordinate $x_i = \operatorname{range}(f_\beta)$ with $i < k$ and $\beta < \alpha$. Fixing $i$ and $\beta$ leaves a continuous map on $A^{k-1}$, whose image is $\le^*$-bounded by the induction hypothesis, say by $h_{i,\beta} \in \mathbb{N}^{\mathbb{N}}$. Because $\alpha < \mathfrak{b}$ and $k$ is finite, the family $\{h_{i,\beta} : i < k,\ \beta < \alpha\}$ has cardinality strictly less than $\mathfrak{b}$, so it admits a common $\le^*$-bound $h'$. The pointwise maximum $\max(h, h')$ then eventually bounds $\Psi(A^k)$, completing the induction. $\blacksquare$
