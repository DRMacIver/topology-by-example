---
name: A countable power is path connected iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: path-connected
status: lean
lean: TopologyByExample.pathPreconnectedSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [path connected](../properties/path-connected.md) if and only
if $X$ is path connected.

## Proof

If $X$ is empty, then so is $X^{\mathbb{N}}$, and both are path connected. Suppose
that $X$ is nonempty.

*If $X$ is path connected.* Let $a, b \in X^{\mathbb{N}}$, and for each $n$ let
$\gamma_n$ be a path in $X$ from $a_n$ to $b_n$. The map
$t \mapsto (\gamma_n(t))_{n \in \mathbb{N}}$ is continuous, since each coordinate
is, so it is a path from $a$ to $b$.

*If $X^{\mathbb{N}}$ is path connected.* Let $x, y \in X$. A path in
$X^{\mathbb{N}}$ between the constant sequences $(x, x, \dots)$ and
$(y, y, \dots)$, followed by the continuous projection to the coordinate $0$, is a
path from $x$ to $y$. $\blacksquare$
