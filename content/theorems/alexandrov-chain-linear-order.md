---
name: Hereditarily connected Alexandrov $T_0$ spaces are linear orders
kind: general
concerns:
  properties: [hereditarily-connected, alexandrov, t0]
status: lean
lean: TopologyByExample.ChainSpace.exists_linearOrder
---
## Statement

Let $X$ be a [hereditarily connected](../properties/hereditarily-connected.md), [Alexandrov](../properties/alexandrov.md), [T₀](../properties/t0.md) space. The relation
$$x\le y\iff x\in\overline{\{y\}}$$
is a linear order on $X$, and the open sets of $X$ are exactly its upper sets.
A map $X\to X$ is continuous if and only if it is monotone, and it is a
homeomorphism if and only if it is an automorphism of the order.

## Proof

The [specialisation preorder](../glossary/specialisation-preorder.md) $\le$ is antisymmetric
because $X$ is T₀. It is total because in a hereditarily connected space, of any two points one
lies in the closure of the other. Every open set is an upper set. Conversely, let $U$ be an
upper set. Each $x\in U$ has a least open neighbourhood, whose points are the $y$ with
$x\le y$. It is contained in $U$, so $U$ is open.

If $f\colon X\to X$ is continuous and $x\in\overline{\{y\}}$, then
$f(x)\in\overline{\{f(y)\}}$, so $f$ is monotone. If $f$ is monotone, the inverse image of an
upper set is an upper set, so $f$ is continuous. Applying this to a bijection and its inverse
gives the last assertion. $\blacksquare$
