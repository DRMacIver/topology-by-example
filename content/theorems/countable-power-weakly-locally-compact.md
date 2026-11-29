---
name: A countable power is weakly locally compact iff the space is compact
kind: transfer
operator: countable-power
clauses:
  - [~result.weakly-locally-compact, arg1.compact]
  - [~arg1.compact, result.weakly-locally-compact]
status: proved
---
## Statement

$X^{\mathbb{N}}$ is [weakly locally compact](../properties/weakly-locally-compact.md)
if and only if $X$ is compact.

## Proof

*If $X$ is compact.* Then $X^{\mathbb{N}}$ is compact, by the theorem that
[a countable power of a compact space is compact](countable-power-compact.md),
and so it is weakly locally compact, since
[compact spaces are weakly locally compact](compact-implies-weakly-locally-compact.md).

*If $X^{\mathbb{N}}$ is weakly locally compact.* If $X$ is empty, it is
compact. Otherwise choose a point $x \in X^{\mathbb{N}}$, a compact set $N$ and
an open set $W$ with $x \in W \subseteq N$. The set $W$ contains a basic open
set $\prod_n U_n$ containing $x$ in which $U_m = X$ for some $m$ (indeed for all
but finitely many). Every point of $X$ is $\pi_m(z)$ for some $z$ in this basic
set: change the $m$-th coordinate of $x$. Hence $\pi_m(N) = X$. As $\pi_m$ is
continuous, $X$ is compact, by the theorem that
[continuous images of compact spaces are compact](continuous-image-compact.md).
$\blacksquare$
