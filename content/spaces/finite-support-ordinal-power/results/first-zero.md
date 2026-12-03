---
name: The first zero coordinate
order: 20
status: lean
lean: TopologyByExample.FiniteSupportOrdinalPower.continuous_surjective_firstZero
---
## Statement

The first zero coordinate defines a continuous surjection from $X$ onto the
discrete natural numbers.

## Proof

For each $x \in X$, let $f(x)$ be the least index $i \in \mathbb{N}$ such that $x(i) = 0$; such an index exists because $x$ has finite support. The singleton $\{0\}$ is clopen in $[0, \omega_1]$, so for each $n \in \mathbb{N}$ the fibre
$$f^{-1}(\{n\}) = \{x \in X : x(i) \ne 0 \text{ for all } i < n \text{ and } x(n) = 0\}$$
is open in $X$, being defined by finitely many clopen coordinate conditions. Thus $f$ is continuous into the discrete space $\mathbb{N}$. For each $n \in \mathbb{N}$, the sequence whose first $n$ entries equal $\omega_1$ and whose remaining entries equal $0$ belongs to $X$ and satisfies $f(x) = n$, so $f$ is surjective. $\blacksquare$

Composing $f$ with the inclusion $\mathbb{N} \hookrightarrow \mathbb{R}$ gives an unbounded continuous real-valued function on $X$, so $X$ is not [pseudocompact](../../../properties/pseudocompact.md).
