---
name: Cofinal tuples meet the defining sets
status: lean
lean: TopologyByExample.TodorcevicStrongS.exists_meeting_of_cofinal_closure
order: 6
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

Let $r \ge 1$ be finite, and let $D, F \subseteq \omega_1^r$. A subset $S \subseteq \omega_1^r$ is *cofinal* if for every $\alpha < \omega_1$ there exists $y \in S$ with $\alpha < y_i$ for all $i < r$. Suppose that $F$ is cofinal, and that every tuple $(f_{y_i})_{i < r}$ with $y \in F$ belongs to the closure of $\{(f_{d_i})_{i < r} : d \in D\}$ in $(\mathbb{N}^{\mathbb{N}})^r$ (equipped with the product topology of Baire space). Then for every $n \in \mathbb{N}$ there exist $d \in D$ and $y \in F$ such that
$$d_i \in H_{y_i} \quad \text{and} \quad f_{d_i} \mathbin{\upharpoonright} n = f_{y_i} \mathbin{\upharpoonright} n \qquad \text{for every } i < r.$$

## Proof

*Reduction to a countable $D$ and cofinal thinning.* Because $(\mathbb{N}^{\mathbb{N}})^r$ is second countable, we may replace $D$ by a countable subset $D_0 \subseteq D$ whose image $\{(f_{d_i})_{i < r} : d \in D_0\}$ has the same closure in $(\mathbb{N}^{\mathbb{N}})^r$. Since $D_0$ is countable and $r$ is finite, choose a countable ordinal $c < \omega_1$ strictly greater than $d_i$ for all $d \in D_0$ and all $i < r$. Whenever a cofinal set $S \subseteq \omega_1^r$ is covered by countably many subsets $S_k$ ($k \in \mathbb{N}$), some $S_k$ is cofinal: otherwise choosing $\alpha_k < \omega_1$ witnessing non-cofinality of $S_k$ yields a countable bound $\sup_{k \in \mathbb{N}} \alpha_k < \omega_1$ contradicting cofinality of $S$.

*Uniformising codes, order, and prefixes.* Start with the cofinal subset $F_0 = \{y \in F : \forall i < r,\; c < y_i\}$. Applying the countable-cover property four times produces a descending chain of cofinal subsets $F_4 \subseteq F_3 \subseteq F_2 \subseteq F_1 \subseteq F_0$:

1. Since $c < y_i$ implies $f_c <^* f_{y_i}$, each $y \in F_0$ has a threshold $m_D \in \mathbb{N}$ such that $f_c(k) < f_{y_i}(k)$ for all $i < r$ and $k \ge m_D$; let $F_1 \subseteq F_0$ be cofinal with a common $m_D$.
2. By the [countability of ordinal-code restrictions](ordinal-codes.md) at level $c$, only countably many tuples $(q_{y_i} \mathbin{\upharpoonright} [0, c))_{i < r}$ occur for $y \in F_1$; let $F_2 \subseteq F_1$ be cofinal on which each restriction $q_{y_i} \mathbin{\upharpoonright} [0, c)$ equals a fixed function $e_i : [0, c) \to \mathbb{N}$.
3. Each $y \in F_2$ has a coordinate $i_0 < r$ attaining $\min_{i < r} y_i$, hence a threshold $m_L \in \mathbb{N}$ with $f_{y_{i_0}}(k) \le f_{y_i}(k)$ for all $i < r$ and $k \ge m_L$; let $F_3 \subseteq F_2$ be cofinal with a fixed $i_0 < r$ and a common $m_L$.
4. Put $M = \max(m_D, m_L, n)$. Only countably many $r$-tuples of length-$M$ sequences in $\mathbb{N}^M$ exist; let $F_4 \subseteq F_3$ be cofinal on which every prefix $f_{y_i} \mathbin{\upharpoonright} M$ is constant.

*Simultaneous escape.* Because $F_4$ is cofinal, $\{y_{i_0} : y \in F_4\}$ is cofinal in $\omega_1$. Hence $\{f_{y_{i_0}} : y \in F_4\}$ is unbounded in $(\mathbb{N}^{\mathbb{N}}, <^*)$, since any eventual upper bound for it would eventually bound every function in the scale $(f_\alpha)_{\alpha < \omega_1}$. Thus there is a coordinate $k_0 \in \mathbb{N}$ on which $\{f_{y_{i_0}}(k_0) : y \in F_4\}$ is unbounded; fixed prefixes of length $M$ force $k_0 \ge M$.

Choose a sequence $(y^{(s)})_{s \in \mathbb{N}}$ in $F_4$ with $f_{y^{(s)}_{i_0}}(k_0) \to \infty$, and fix a nonprincipal ultrafilter $\mathcal{U}$ on $\mathbb{N}$. For every $i < r$, since $k_0 \ge M \ge m_L$, we have $f_{y^{(s)}_i}(k_0) \ge f_{y^{(s)}_{i_0}}(k_0) \to \infty$, so there is a least coordinate $m_i \in \mathbb{N}$ at which $(f_{y^{(s)}_i}(m_i))_{s \in \mathbb{N}}$ tends to $\infty$ along $\mathcal{U}$. For each $k < m_i$, failing to tend to $\infty$ along $\mathcal{U}$ implies that $f_{y^{(s)}_i}(k)$ lies in a finite set on some member of $\mathcal{U}$, and hence takes a single constant value $t_i(k) \in \mathbb{N}$ on a member of $\mathcal{U}$. Taking finite intersections in $\mathcal{U}$ shows that for every $R \in \mathbb{N}$ there is $y \in F_4$ with $f_{y_i} \mathbin{\upharpoonright} m_i = t_i$ and $f_{y_i}(m_i) > R$ for all $i < r$. Fixed depth-$M$ prefixes on $F_4$ force $m_i \ge M$ for every $i < r$.

*Constructing the meeting pair.* Choose one $x \in F_4$ with $f_{x_i} \mathbin{\upharpoonright} m_i = t_i$ for all $i < r$. Since $(f_{x_i})_{i < r}$ lies in the closure of $\{(f_{d_i})_{i < r} : d \in D_0\}$ in $(\mathbb{N}^{\mathbb{N}})^r$, there exists $d \in D_0$ such that $f_{d_i} \mathbin{\upharpoonright} m_i = t_i$ for all $i < r$. As $d_i < c$, we have $f_{d_i} <^* f_c$ for each $i < r$; pick $N \in \mathbb{N}$ so that $f_{d_i}(k) < f_c(k)$ for all $i < r$ and all $k \ge N$. Set
$$R = \max\Bigl(f_c(N),\; \max_{i < r} e_i(d_i)\Bigr),$$
and choose $y \in F_4$ with $f_{y_i} \mathbin{\upharpoonright} m_i = t_i$ and $f_{y_i}(m_i) > R$ for all $i < r$.

For each $i < r$, we check that $f_{d_i}(m_i) < f_{y_i}(m_i)$: if $m_i < N$, strict monotonicity of $f_{d_i}$ yields $f_{d_i}(m_i) < f_{d_i}(N) < f_c(N) \le R < f_{y_i}(m_i)$; if $m_i \ge N$, then $m_i \ge M \ge m_D$ yields $f_{d_i}(m_i) < f_c(m_i) < f_{y_i}(m_i)$. Because $f_{d_i}$ and $f_{y_i}$ agree on $\{0, \dots, m_i - 1\}$ and differ at $m_i$, we have $\Delta(f_{d_i}, f_{y_i}) = m_i$. Moreover, $d_i < c < y_i$ and
$$q_{y_i}(d_i) = e_i(d_i) \le R < f_{y_i}(m_i) = f_{y_i}(\Delta(f_{d_i}, f_{y_i})),$$
so $d_i \in H_{y_i}$. Finally, since $n \le M \le m_i$, we obtain $f_{d_i} \mathbin{\upharpoonright} n = t_i \mathbin{\upharpoonright} n = f_{y_i} \mathbin{\upharpoonright} n$ for every $i < r$. $\blacksquare$
