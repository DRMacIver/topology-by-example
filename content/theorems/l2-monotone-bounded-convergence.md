---
name: Monotone bounded convergence in real ℓ²
kind: general
status: lean
lean: TopologyByExample.CompleteErdos.exists_limit_of_monotone_bounded
concerns:
  spaces:
  - complete-erdos-space
---
## Statement

Let $u^{(n)}\in\ell^2(\mathbb N,\mathbb R)$ have nonnegative coordinates. Suppose each coordinate increases with $n$ and $\|u^{(n)}\|_2\leq C$ for every $n$. Then there is $u\in\ell^2$ such that $u^{(n)}\to u$ in norm, $\|u\|_2\leq C$, and $0\leq u^{(n)}_i\leq u_i$ for every $n,i$.

## Proof

Each coordinate is bounded above by $C$, so has a supremum $u_i$ and converges to it. Passing to the limit in each finite sum of coordinate squares gives $\sum_{i\in F}u_i^2\leq C^2$. Consequently $u\in\ell^2$ with norm at most $C$. Monotonicity gives $0\leq u^{(n)}_i\leq u_i$.

The squared differences $(u^{(n)}_i-u_i)^2$ converge to zero coordinatewise and are bounded by the summable sequence $u_i^2$. Dominated convergence for series gives $\|u^{(n)}-u\|_2^2\to0$, and hence norm convergence. $\blacksquare$
