---
name: A countable power is connected iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: connected
status: lean
lean: TopologyByExample.preconnectedSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [connected](../properties/connected.md) if and only if $X$ is
connected.

## Proof

If $X$ is empty, then so is $X^{\mathbb{N}}$, and both are connected. Suppose that
$X$ is nonempty, and write $\pi_n : X^{\mathbb{N}} \to X$ for the projections.

*If $X$ is connected.* Fix $a \in X^{\mathbb{N}}$. For each $m$, let
$f_m : X^{m+1} \to X^{\mathbb{N}}$ send $(x_0, \dots, x_m)$ to the sequence
$(x_0, \dots, x_m, a_{m+1}, a_{m+2}, \dots)$. It is continuous, since each
coordinate is, and $X^{m+1}$ is connected by the theorem that
[a product of two nonempty spaces is connected iff both factors are](product-connected.md),
applied $m$ times; so its image $D_m$ is connected. Every $D_m$ contains $a$, so
their union $D$ is connected. The set $D$ of sequences that agree with $a$ beyond
some index is dense: a nonempty basic open set
$U_0 \times \dots \times U_m \times X \times X \times \cdots$ contains the point
$(x_0, \dots, x_m, a_{m+1}, \dots)$ of $D$ for any $x_n \in U_n$. The closure of a
connected set is connected, so $X^{\mathbb{N}} = \overline{D}$ is connected.

*If $X^{\mathbb{N}}$ is connected.* The projection $\pi_0$ is continuous and, since
$X$ is nonempty, surjective. A continuous image of a connected space is connected.
$\blacksquare$
