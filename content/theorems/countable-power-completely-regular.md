---
name: A countable power is completely regular iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: completely-regular
status: lean
lean: TopologyByExample.completelyRegularSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [completely regular](../properties/completely-regular.md) if and only if $X$ is completely regular.

## Proof

Write $\pi_n : X^{\mathbb{N}} \to X$ for the projections.

*If $X$ is completely regular.* Let $F$ be closed and $x \notin F$. Some basic open set $\prod_n U_n$ contains $x$ and misses $F$, with $U_n = X$ for all $n > m$. For $n \le m$ choose a continuous $f_n : X \to [0, 1]$ with $f_n(x_n) = 0$ and $f_n = 1$ on $X \setminus U_n$. Then $h(z) = \max_{n \le m} f_n(z_n)$ is continuous, $h(x) = 0$, and $h = 1$ on $F$, since a point $z \in F$ has $z_n \notin U_n$ for some $n \le m$.

*If $X^{\mathbb{N}}$ is completely regular.* The map $\delta : X \to X^{\mathbb{N}}$ sending a point to the constant sequence is an embedding, by the theorem that [a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md). So $X$ is completely regular, by the theorem that [subspaces of completely regular spaces are completely regular](subspace-completely-regular.md). $\blacksquare$
