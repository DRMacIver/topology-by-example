---
name: A countable power is second countable iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: second-countable
status: lean
lean: TopologyByExample.secondCountableTopology_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [second countable](../properties/second-countable.md) if and
only if $X$ is second countable.

## Proof

*If $X$ is second countable.* Let $\mathcal{B}$ be a countable base of $X$, and
let $\mathcal{C}$ be the family of sets $\prod_n U_n$ such that, for some
$m \in \mathbb{N}$, $U_n \in \mathcal{B}$ for $n \le m$ and $U_n = X$ for
$n > m$. For each $m$ there are countably many such sets, so $\mathcal{C}$ is
countable, and its members are open. We show that $\mathcal{C}$ is a base. Let
$W \subseteq X^{\mathbb{N}}$ be open and $x = (x_n) \in W$. Then $W$ contains a
basic open set $\prod_n V_n$ containing $x$, with each $V_n$ open in $X$ and
$V_n = X$ for $n > m$, say. For $n \le m$ choose $U_n \in \mathcal{B}$ with
$x_n \in U_n \subseteq V_n$, and put $U_n = X$ for $n > m$. Then $\prod_n U_n$
belongs to $\mathcal{C}$, contains $x$ and lies in $W$.

*If $X^{\mathbb{N}}$ is second countable.* The space $X$ is homeomorphic to the
subspace of constant sequences of $X^{\mathbb{N}}$, by the theorem that
[a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md),
and [subspaces of second countable spaces are second countable](subspace-second-countable.md).
$\blacksquare$
