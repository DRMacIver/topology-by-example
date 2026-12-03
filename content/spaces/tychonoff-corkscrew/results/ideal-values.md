---
name: Continuous functions at the ends
status: lean
lean: TopologyByExample.TychonoffCorkscrew.ideal_values_eq
order: 20
references:
  - {source: steen-seebach-2e, locator: 'Example 90, item 3'}
---
## Statement

Every continuous map from the Tychonoff corkscrew $X$ to a metric space takes the same value at $a^-$ and $a^+$.

## Proof

Let $f : X \to M$ be a continuous map to a metric space $M$, and for each $n \in \mathbb{Z}$ write $f_n = f \circ q_n : P \to M$. Since each $f_n$ is continuous on the deleted Tychonoff plank $P$, there is a countable ordinal $b_n < \omega_1$ such that $f_n$ is [constant along every row beyond $b_n$](../../deleted-tychonoff-plank/results/eventually-constant-rows.md): that is, $f_n(\alpha, k) = f_n(b_n, k)$ whenever $b_n \le \alpha \le \omega_1$ and $(\alpha, k) \in P$. Set $c_n = f_n(b_n, \omega) \in M$; then $f_n(\alpha, \omega) = c_n$ for all countable ordinals $\alpha \ge b_n$.

We show that $c_n = c_{n+1}$ for every $n \in \mathbb{Z}$.

*If $n$ is even.* Then $P_n$ and $P_{n+1}$ are glued along their top edges $H$, so $q_n(\alpha, \omega) = q_{n+1}(\alpha, \omega)$ for every $\alpha < \omega_1$. Evaluating $f$ at $\alpha = \max(b_n, b_{n+1})$ gives
$$c_n = f_n(\alpha, \omega) = f_{n+1}(\alpha, \omega) = c_{n+1}.$$

*If $n$ is odd.* Then $P_n$ and $P_{n+1}$ are glued along their right edges $K$, so $f_n(\omega_1, k) = f_{n+1}(\omega_1, k)$ for every $k \in \mathbb{N}$. For each $k \in \mathbb{N}$, constancy along the row of $k$ gives $f_n(\omega_1, k) = f_n(b_n, k)$. As $k \to \infty$, $(b_n, k) \to (b_n, \omega)$ in $P$, so by continuity of $f_n$ we have $f_n(\omega_1, k) \to f_n(b_n, \omega) = c_n$. By the same argument in $P_{n+1}$, the identical sequence $f_{n+1}(\omega_1, k)$ converges to $c_{n+1}$. Because $M$ is a metric space (hence Hausdorff), limits are unique, so $c_n = c_{n+1}$.

By induction in both directions, all $c_n$ coincide with a single value $c = c_0 \in M$. Finally, every neighbourhood of $a^+$ contains $q_n(P)$ for all sufficiently large $n$, so the sequence $q_n(b_n, \omega)$ converges to $a^+$ as $n \to +\infty$, and similarly $q_n(b_n, \omega) \to a^-$ as $n \to -\infty$. Since $f(q_n(b_n, \omega)) = c_n = c$ for every $n$, continuity of $f$ and uniqueness of limits in $M$ yield $f(a^+) = c = f(a^-)$. $\blacksquare$
