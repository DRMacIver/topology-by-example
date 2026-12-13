---
value: false
status: lean
lean: TopologyByExample.CoreProductTransfers.sequentialFanTimesRationals_not_sequentialSpace
---
For each $m, n \in \mathbb{N}$, choose a rational number $q_{m, n}$ satisfying $\sqrt{2}/(m + 1) < q_{m, n} < \sqrt{2}/(m + 1) + 1/(n + 1)$, and let $C = \{((m, n), q_{m, n}) : m, n \in \mathbb{N}\}$, where $(m, n)$ denotes the $n$-th point of the $m$-th spine of the [sequential fan](../sequential-fan/index.md).

*The point $(\infty, 0)$ lies in $\overline{C} \setminus C$.* Every basic open neighbourhood $U \times V$ of $(\infty, 0)$ contains an $\varepsilon$-ball around $0$ in $\mathbb{Q}$ for some $\varepsilon > 0$. Choose $m$ with $\sqrt{2}/(m + 1) < \varepsilon / 2$, and then $n$ large enough that $1/(n + 1) < \varepsilon / 2$ and $(m, n) \in U$; then $((m, n), q_{m, n}) \in C \cap (U \times V)$.

*The set $C$ is sequentially closed.* Suppose a sequence $((m_k, n_k), q_{m_k, n_k})$ in $C$ converges to $(x, y)$. If $x$ lies on a spine, then $x$ is isolated, so the sequence is eventually constant and $(x, y) \in C$. If $x = \infty$, then $(m_k)$ can take only finitely many values (otherwise selecting one term per spine gives a closed discrete subsequence missing $\infty$). Hence some spine $m_0$ occurs infinitely often along a subsequence $(k_j)$, with $n_{k_j} \to \infty$. Then $q_{m_0, n_{k_j}}$ converges in $\mathbb{R}$ both to $\sqrt{2}/(m_0 + 1)$ and to $y \in \mathbb{Q}$, contradicting the irrationality of $\sqrt{2}/(m_0 + 1)$.

Thus $C$ is sequentially closed but not closed, so the product is not [sequential](../../properties/sequential.md). $\blacksquare$
