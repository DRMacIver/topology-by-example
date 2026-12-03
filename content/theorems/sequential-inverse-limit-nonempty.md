---
name: Nonemptiness of sequential inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.nonempty_carrier
concerns:
  properties: [compact, t2]
references:
  - {source: nadler-continuum-theory, locator: "2.2–2.4, pp. 18–19"}
---
## Statement

Let $(X_n)_{n \ge 0}$ be a sequence of nonempty compact Hausdorff spaces with continuous bonding maps $f_n : X_{n+1} \to X_n$. Then their *inverse limit*, the subspace
$$L = \left\{x \in \prod_{n \ge 0} X_n : f_n(x_{n+1}) = x_n \text{ for every } n \in \mathbb{N}\right\}$$
of the product $\prod_{n \ge 0} X_n$, is nonempty.

## Proof

Let $P = \prod_{n \ge 0} X_n$, which is nonempty and, by Tychonoff's theorem, compact. For each $m \in \mathbb{N}$, let
$$K_m = \{x \in P : f_i(x_{i+1}) = x_i \text{ for all } i < m\}.$$
For each $i < m$, the equation $f_i(x_{i+1}) = x_i$ equates two continuous maps into the Hausdorff space $X_i$, so $K_m$ is closed in $P$. Each $K_m$ is nonempty: choose any point $y \in P$, keep coordinates $m, m+1, \dots$ equal to $y_k$, and define coordinates $m-1, \dots, 0$ downward by $x_i = f_i(x_{i+1})$ to obtain a point $x \in K_m$.

The sets $K_m$ form a decreasing sequence of nonempty closed subsets of the compact space $P$. Every finite subfamily contains a smallest member $K_M$, which is nonempty, so $\{K_m : m \in \mathbb{N}\}$ has the finite intersection property. Hence $L = \bigcap_{m \ge 0} K_m$ is nonempty. $\blacksquare$
