---
name: A countable power of an ω-bounded space is ω-bounded
kind: transfer
operator: countable-power
rule: all-implies
property: omega-bounded
status: proved
---
## Statement

If $X$ is [ω-bounded](../properties/omega-bounded.md), then so is
$X^{\mathbb{N}}$.

## Proof

Let $A \subseteq X^{\mathbb{N}}$ be countable. Each $\pi_n(A)$ is countable, so
its closure $K_n$ in $X$ is compact. The set $K = \prod_n K_n$ is compact, by
[Tychonoff's theorem](tychonoff.md). It is closed in $X^{\mathbb{N}}$: its
complement is the union of the open sets $\pi_n^{-1}(X \setminus K_n)$. It
contains $A$, since $\pi_n(A) \subseteq K_n$ for every $n$. So $\overline{A}$
is a closed subset of the compact set $K$, and hence compact. $\blacksquare$
