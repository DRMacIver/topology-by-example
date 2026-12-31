---
name: A Cantor retract
when: [infinite]
status: lean
lean: TopologyByExample.BinaryChevron.cantor_retract
order: 5
---
## Statement

Suppose $I$ is infinite. For either choice of tests there is a continuous
map $p$ from the tree onto the [Cantor set](../../../spaces/cantor-set/index.md)
and a continuous map $s$ back with $p\circ s$ the identity.

## Proof

Let $C$ be the initial segment of coordinates having only finitely many
predecessors. If $C$ were finite, the least element of $I\setminus C$
would have only finitely many predecessors, a contradiction.

Choose distinct $i_n\in C$ for $n\in\mathbb N$. Define $p(x)_n$ to be
$x(i_n)$ when $i_n\in D_x$ and zero otherwise. If the bit is present,
a test fixes it. If it is absent, $D_x$ lies among the finitely many
predecessors of $i_n$, so $x$ is [isolated](isolated.md). Thus each
coordinate of $p$ is continuous.

Choose $r:C\to\mathbb N$ with $r(i_n)=n$. For a binary sequence $b$ let
$s(b)$ have domain $C$ and value $b_{r(i)}$ at $i$. No node in the
image of $s$ strictly extends another, and every test at a coordinate
in $C$ fixes only finitely many bits. Hence the preimage of each basic
neighbourhood of $s(b)$ contains a product neighbourhood of $b$.
This proves continuity of $s$, and $p(s(b))=b$ by construction.
$\blacksquare$
