---
name: A countable power is first countable iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.firstCountableTopology_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [first countable](../properties/first-countable.md) if and
only if $X$ is first countable.

## Proof

*If $X$ is first countable.* Let $x = (x_n) \in X^{\mathbb{N}}$, and for each $n$
let $\mathcal{B}_n$ be a countable neighbourhood base at $x_n$ in $X$. Let
$\mathcal{N}$ be the family of sets
$$\pi_0^{-1}(B_0) \cap \dots \cap \pi_m^{-1}(B_m), \qquad m \in \mathbb{N},\ B_i \in \mathcal{B}_i.$$
These are neighbourhoods of $x$, and there are countably many of them. We show
that $\mathcal{N}$ is a neighbourhood base at $x$. Every neighbourhood of $x$
contains a basic open set $\prod_n U_n$ containing $x$, with $U_n = X$ for
$n > m$, say. Choose $B_i \in \mathcal{B}_i$ with $B_i \subseteq U_i$ for
$i \le m$. Then
$\pi_0^{-1}(B_0) \cap \dots \cap \pi_m^{-1}(B_m) \subseteq \prod_n U_n$.

*If $X^{\mathbb{N}}$ is first countable.* The space $X$ is homeomorphic to the
subspace of constant sequences of $X^{\mathbb{N}}$, by the theorem that
[a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md).
A subspace $S$ of a first countable space is first countable: if $\mathcal{B}$
is a countable neighbourhood base at $s \in S$, the sets $B \cap S$,
$B \in \mathcal{B}$, form one in $S$. So $X$ is first countable. $\blacksquare$
