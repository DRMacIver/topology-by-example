---
name: A well-ordered space whose closed initial rays are open is scattered
kind: general
status: lean
lean: TopologyByExample.scatteredSpace_of_isOpen_Iic
concerns:
  properties: [scattered]
---
## Statement

Let $X$ be a space whose underlying set carries a well-order $<$ (a linear order
in which every nonempty subset has a least element) such that the set
$\{x : x \le a\}$ is open in $X$ for every $a \in X$. Then $X$ is
[scattered](../properties/scattered.md).

## Proof

Let $S \subseteq X$ be nonempty, and let $a$ be its least element. The open set
$\{x : x \le a\}$ contains $a$, and a point of $S$ in it is at most $a$ and at least
$a$, so equal to $a$. So $a$ is isolated in $S$. $\blacksquare$

The topology of $X$ need not be the order topology of $<$; the proof uses only the
openness of the sets $\{x : x \le a\}$.
