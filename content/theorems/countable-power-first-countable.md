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
countable neighbourhood base at $x_n$ in $X$. Let $\mathcal{N}$ be the family of
sets
$$\pi_0^{-1}(B_0) \cap \dots \cap \pi_m^{-1}(B_m), \qquad m \in \mathbb{N},\ B_i \in \mathcal{B}_i.$$
These are neighbourhoods of $x$, and there are countably many of them. We show
that $\mathcal{N}$ is a neighbourhood base at $x$. Every neighbourhood of $x$
contains a basic open set $\prod_n U_n$ containing $x$, with $U_n = X$ for
$n > m$, say. Choose $B_i \in \mathcal{B}_i$ with $B_i \subseteq U_i$ for
$i \le m$. Then
$\pi_0^{-1}(B_0) \cap \dots \cap \pi_m^{-1}(B_m) \subseteq \prod_n U_n$. $\blacksquare$
