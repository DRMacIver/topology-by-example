---
name: A countable power of a first countable space is first countable
kind: transfer
operator: countable-power
rule: all-implies
property: first-countable
status: lean
lean: instance
---
## Statement

If $X$ is first countable, then so is $X^{\mathbb{N}}$.

## Proof

Let $x = (x_n) \in X^{\mathbb{N}}$, and for each $n$ let $\mathcal{B}_n$ be a
countable neighbourhood base at $x_n$ in $X$. The sets
$\pi_0^{-1}(B_0) \cap \dots \cap \pi_m^{-1}(B_m)$ with $m \in \mathbb{N}$ and
$B_i \in \mathcal{B}_i$ are countably many neighbourhoods of $x$. Every
neighbourhood of $x$ contains a basic set $\prod_n U_n$ containing $x$ with
$U_n = X$ for $n > m$; choosing $B_i \in \mathcal{B}_i$ with
$B_i \subseteq U_i$ for $i \le m$ gives one of these sets inside it.
$\blacksquare$
