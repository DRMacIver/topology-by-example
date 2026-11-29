---
value: true
status: proved
---
## Proof

Let $\alpha \in \omega_1$.

- If $\alpha = 0$ or $\alpha$ is a successor $\gamma + 1$, then $\{\alpha\}$ is
  open: it is $\{s : s < 1\}$, or the interval $(\gamma, \alpha + 1)$. So
  $\{\{\alpha\}\}$ is a neighbourhood base at $\alpha$.
- If $\alpha$ is a limit ordinal, then $[0, \alpha)$ is countable and has no
  greatest element, so it has a cofinal sequence
  $\alpha_0 < \alpha_1 < \cdots < \alpha$ (enumerate $[0, \alpha)$ as
  $\gamma_0, \gamma_1, \dots$ and let $\alpha_n$ be the largest of
  $\gamma_0, \dots, \gamma_n$). The open intervals
  $(\alpha_n, \alpha + 1) = \{s : \alpha_n < s \le \alpha\}$ contain $\alpha$.
  A basic open set containing $\alpha$ contains a set
  $\{s : a < s \le \alpha\}$ with $a < \alpha$ (as in the proof that the space is
  [ω-bounded](omega-bounded.md)), and some $\alpha_n \ge a$, so it contains
  $(\alpha_n, \alpha + 1)$.

In both cases $\alpha$ has a countable neighbourhood base. $\blacksquare$
