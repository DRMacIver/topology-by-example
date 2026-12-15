---
value: true
status: lean
lean: instance
---
## Proof

For each $x \in I_n$, the closure of $\{x\}$ is the summand $I_n$: $I_n$ is closed as the complement of $\bigcup_{m \ne n} I_m$, and every open set containing a point of $I_n$ contains all of $I_n$. Every autohomeomorphism $h$ of $\Sigma$ satisfies $h(\overline{\{x\}}) = \overline{\{h(x)\}}$, so if $h(x) \in I_m$ then $h$ restricts to a bijection from $I_n$ onto $I_m$, forcing $m = n$. Conversely, for any $x, y \in I_n$, the bijection swapping $x$ and $y$ and fixing all other points preserves every summand $I_k$, so it is an autohomeomorphism taking $x$ to $y$. Thus the homeomorphism orbit of $x \in I_n$ is $I_n$, which is open. $\blacksquare$
