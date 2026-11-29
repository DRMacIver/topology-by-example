---
name: A countable power is sequentially compact iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: sequentially-compact
status: lean
lean: TopologyByExample.seqCompactSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [sequentially compact](../properties/sequentially-compact.md)
if and only if $X$ is sequentially compact.

## Proof

*If $X$ is sequentially compact.* This is the case $X_n = X$ for every
$n \in \mathbb{N}$ of the theorem that
[countable products of sequentially compact spaces are sequentially compact](countable-product-sequentially-compact.md).

*If $X^{\mathbb{N}}$ is sequentially compact.* Let $(x_k)$ be a sequence in $X$,
and let $c_k = (x_k, x_k, \dots) \in X^{\mathbb{N}}$ be the constant sequence with
value $x_k$. Some subsequence $(c_{k_j})$ converges to a point
$z \in X^{\mathbb{N}}$. The projection $\pi_0 : X^{\mathbb{N}} \to X$ is
continuous, so $x_{k_j} = \pi_0(c_{k_j})$ converges to $\pi_0(z)$. So $X$ is
sequentially compact. $\blacksquare$
