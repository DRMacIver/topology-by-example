---
name: Surjective projections of an inverse limit
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.surjective_projection
concerns:
  properties: []
references:
  - {source: nadler-continuum-theory, locator: "Exercise 2.14, p. 25"}
---
## Statement

Let $(X_n)_{n \ge 0}$ be a sequence of nonempty topological spaces with continuous surjective bonding maps $f_n : X_{n+1} \to X_n$, and let
$$L = \left\{x \in \prod_{n \ge 0} X_n : f_n(x_{n+1}) = x_n \text{ for every } n \in \mathbb{N}\right\}$$
be their *inverse limit*, with coordinate projections $\pi_n(x) = x_n$. Then every coordinate projection $\pi_m : L \to X_m$ is surjective.

## Proof

Using the surjectivity of each $f_n$, choose a right inverse $g_n : X_n \to X_{n+1}$ satisfying $f_n(g_n(z)) = z$ for all $z \in X_n$. Given $m \in \mathbb{N}$ and $y \in X_m$, define a sequence $x = (x_n)_{n \ge 0} \in \prod_{n \ge 0} X_n$ by setting $x_m = y$, defining $x_{n+1} = g_n(x_n)$ recursively for all $n \ge m$, and defining $x_n = f_n(x_{n+1})$ recursively downward for $n = m-1, \dots, 0$.

Then $f_n(x_{n+1}) = x_n$ holds for $n < m$ by construction and for $n \ge m$ because $f_n(g_n(x_n)) = x_n$. Thus $x \in L$ and $\pi_m(x) = x_m = y$. $\blacksquare$
