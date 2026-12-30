---
name: Open sets in quasi-regular spaces with completely regular neighbourhoods contain nonempty cozero sets
kind: general
concerns:
  properties: [quasi-regular, completely-regular, strongly-connected]
status: lean
lean: TopologyByExample.LocalCozero.inside
---
## Statement

Let $X$ be [quasi-regular](../properties/quasi-regular.md) and suppose
each point has a [completely regular](../properties/completely-regular.md)
neighbourhood. Every nonempty open set $U$ contains a nonempty
[cozero set](../glossary/zero-and-cozero-sets.md). Equivalently, there
is a continuous $f:X\to\mathbb R$ vanishing outside $U$ and nonzero
somewhere.

## Proof

Choose $x\in U$ and a completely regular neighbourhood $W$ of $x$.
Quasi-regularity gives a nonempty open set $V$ whose closure is contained
in $U\cap\operatorname{int}W$. In particular $\overline V$ is completely
regular as a subspace of $W$.

Choose $z\in V$. On $\overline V$ take a continuous real function that
is $1$ at $z$ and $0$ on $\overline V\setminus V$. Extend it by zero on
$X\setminus V$. The definitions agree on the intersection of the two
closed sets $\overline V$ and $X\setminus V$, so the resulting function
is continuous. Its cozero set is nonempty and contained in $V$.
$\blacksquare$
