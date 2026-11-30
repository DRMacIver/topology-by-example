---
name: A countable power is zero-dimensional iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: zero-dimensional
status: lean
lean: TopologyByExample.zeroDimensionalSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [zero-dimensional](../properties/zero-dimensional.md) if and
only if $X$ is zero-dimensional.

## Proof

Write $\pi_n : X^{\mathbb{N}} \to X$ for the projections.

*If $X$ is zero-dimensional.* Let $W$ be open and $a \in W$. Some basic open set
$U_0 \times \dots \times U_m \times X \times X \times \cdots$ contains $a$ and lies
in $W$. Choose sets $V_n$, open and closed in $X$, with $a_n \in V_n \subseteq U_n$
for $n \le m$. The set
$\pi_0^{-1}(V_0) \cap \dots \cap \pi_m^{-1}(V_m)$ is a finite intersection of open
and closed sets, so it is open and closed, and it contains $a$ and lies in $W$.

*If $X^{\mathbb{N}}$ is zero-dimensional.* The map $\delta$ sending a point to the
constant sequence is an
[embedding of $X$ in $X^{\mathbb{N}}$](countable-power-diagonal-embedding.md). Let
$W$ be open in $X$ and $x \in W$. Then $W = \delta^{-1}(W')$ for some open $W'$,
and some set $U$, open and closed in $X^{\mathbb{N}}$, satisfies
$\delta(x) \in U \subseteq W'$. Then $\delta^{-1}(U)$ is open and closed, and
$x \in \delta^{-1}(U) \subseteq W$. $\blacksquare$
