---
value: true
status: lean
lean: TopologyByExample.KhalimskySequenceInterval.paracompactSpace
---
Let $\mathcal{U}$ be an open cover of $X$. We construct a locally finite open refinement
$\mathcal{V}$ of $\mathcal{U}$ covering $X$.

For each $x \in X$, choose a member $U_x \in \mathcal{U}$ containing $x$. Using the openness
conditions for these chosen sets:

- For each $t \in I$ and each $m \in M$ with $e(m) = t$, condition (2) applied to
  $\mathrm{top}(t) \in U_{\mathrm{top}(t)}$ yields $K_+(m) \in \mathbb{N}$ such that
  $\mathrm{line}(m, k) \in U_{\mathrm{top}(t)}$ for all $k \ge 2K_+(m)$.
- For each $\sigma \in \Sigma$, condition (4) applied to
  $\mathrm{seq}(\sigma, \infty) \in U_{\mathrm{seq}(\sigma, \infty)}$ yields $N_\sigma \in \mathbb{N}$
  such that $\mathrm{seq}(\sigma, n) \in U_{\mathrm{seq}(\sigma, \infty)}$ for all
  $n \ge N_\sigma$.
- For each $m \in M$, define $U^*(m) = U_{\mathrm{seq}(\sigma, \infty)}$ if $m = (\sigma, \infty)$
  or $m = (\sigma, n)$ with $n \ge N_\sigma$, and $U^*(m) = U_{\mathrm{seq}(\sigma, n)}$ if
  $m = (\sigma, n)$ with $n < N_\sigma$. Since $\mathrm{seq}(m) \in U^*(m)$ in every case,
  condition (3) yields $K_-(m) \in \mathbb{N}$ such that $\mathrm{line}(m, k) \in U^*(m)$ for all
  $k \le -2K_-(m)$.

For each $m \in M$ and $k \in \mathbb{Z}$, write $B(m, k) = \{\mathrm{line}(m, k)\}$ if $k$ is
even and $B(m, k) = \{\mathrm{line}(m, k - 1), \mathrm{line}(m, k), \mathrm{line}(m, k + 1)\}$ if
$k$ is odd. Each $B(m, k)$ is open in $X$, and any open set containing $\mathrm{line}(m, k)$
contains $B(m, k)$ by condition (1).

Define the refinement $\mathcal{V}$ to consist of:

1. for each $t \in I$, the open set
   $$V_{\mathrm{top}}(t) = \{\mathrm{top}(t)\} \cup \{\mathrm{line}(m, k) : e(m) = t,\; k \ge 2K_+(m)\} \subseteq U_{\mathrm{top}(t)};$$
2. for each $\sigma \in \Sigma$, the open set
   $$V_\infty(\sigma) = \{\mathrm{seq}(\sigma, \infty)\} \cup \{\mathrm{seq}(\sigma, n) : n \ge N_\sigma\} \cup \{\mathrm{line}(\sigma, \infty, k) : k \le -2K_-(\sigma, \infty)\} \cup \bigcup_{n \ge N_\sigma} \{\mathrm{line}(\sigma, n, k) : k \le -2K_-(\sigma, n)\} \subseteq U_{\mathrm{seq}(\sigma, \infty)};$$
3. for each $\sigma \in \Sigma$ and $n < N_\sigma$, the open set
   $$V_n(\sigma) = \{\mathrm{seq}(\sigma, n)\} \cup \{\mathrm{line}(\sigma, n, k) : k \le -2K_-(\sigma, n)\} \subseteq U_{\mathrm{seq}(\sigma, n)};$$
4. for each $m \in M$ and each integer $k$ with $-2K_-(m) < k < 2K_+(m)$, the open set
   $$V_{\mathrm{mid}}(m, k) = B(m, k) \subseteq U_{\mathrm{line}(m, k)}.$$

Every set in $\mathcal{V}$ is open in $X$ (because the endpoints $2K_+(m)$ and $-2K_-(m)$ are even)
and lies inside a member of $\mathcal{U}$. Together they cover $X$: each $\mathrm{top}(t)$ lies in
$V_{\mathrm{top}}(t)$, each $\mathrm{seq}(m)$ lies in $V_\infty(\sigma)$ or $V_n(\sigma)$, and
each $\mathrm{line}(m, k)$ lies in $V_{\mathrm{top}}(e(m))$ when $k \ge 2K_+(m)$, in the
$\mathrm{seq}$-set of $m$ when $k \le -2K_-(m)$, and in $V_{\mathrm{mid}}(m, k)$ when
$-2K_-(m) < k < 2K_+(m)$.

Moreover, whenever $-2K_-(m) < k < 2K_+(m)$, every point $\mathrm{line}(m, j) \in B(m, k)$ satisfies
$-2K_-(m) \le j \le 2K_+(m)$ because both bounds are even. We now verify local finiteness of
$\mathcal{V}$ at every point of $X$.

- *At $\mathrm{top}(t)$.* The open neighbourhood
  $W = \{\mathrm{top}(t)\} \cup \{\mathrm{line}(m, k) : e(m) = t,\; k \ge 2K_+(m) + 2\}$ meets only
  $V_{\mathrm{top}}(t)$: distinct $V_{\mathrm{top}}(s)$ have $e(m) = s \ne t$, every line point in
  a $V_{\mathrm{mid}}(m, k)$ has integer coordinate at most $2K_+(m) < 2K_+(m) + 2$, and every line
  point in a $V_\infty(\sigma)$ or $V_n(\sigma)$ has integer coordinate at most
  $-2K_-(m) \le 0 < 2K_+(m) + 2$.
- *At $\mathrm{seq}(\sigma, \infty)$.* Replacing each $K_-(\sigma, i)$ in the definition of
  $V_\infty(\sigma)$ by $K_-(\sigma, i) + 1$ produces an open neighbourhood $W$ of
  $\mathrm{seq}(\sigma, \infty)$ whose line points all satisfy $k \le -2K_-(\sigma, i) - 2$. Thus
  $W$ is disjoint from every $V_{\mathrm{top}}(t)$ (which has $k \ge 0$), every
  $V_{\mathrm{mid}}(m, k)$ (which has $k \ge -2K_-(m)$), every $V_n(\sigma')$ (which has
  $\sigma' \ne \sigma$ or $n < N_\sigma$), and every $V_\infty(\sigma')$ with $\sigma' \ne \sigma$,
  meeting only $V_\infty(\sigma)$.
- *At $\mathrm{seq}(\sigma, n)$.* The open neighbourhood
  $W = \{\mathrm{seq}(\sigma, n)\} \cup \{\mathrm{line}(\sigma, n, k) : k \le -2K_-(\sigma, n) - 2\}$
  misses all $V_{\mathrm{top}}(t)$ and all $V_{\mathrm{mid}}(m, k)$ by the same coordinate bounds,
  and can meet only $V_\infty(\sigma)$ and $V_n(\sigma)$.
- *At $\mathrm{line}(m, k)$.* The open neighbourhood $B(m, k)$ lies entirely inside the line
  indexed by $m$, so it can meet only $V_{\mathrm{top}}(e(m))$, the at most two sets among
  $V_\infty(\sigma)$ and $V_n(\sigma)$ for the sequence $\sigma$ of $m$, and the finitely many sets
  $V_{\mathrm{mid}}(m, j)$ with $-2K_-(m) < j < 2K_+(m)$.

Hence $\mathcal{V}$ is a locally finite open refinement of $\mathcal{U}$ covering $X$, so $X$ is
paracompact. $\blacksquare$
