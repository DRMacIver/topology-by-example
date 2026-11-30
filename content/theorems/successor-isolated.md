---
name: In a linear order without a greatest element, successors are isolated
kind: general
status: lean
lean: TopologyByExample.isOpen_singleton_succ
---
## Statement

Let $X$ be a linearly ordered set with its order topology, with no greatest
element, in which every element $a$ has a *successor* $a^+$: a least element
greater than $a$. Then for every $a \in X$ the point $a^+$ is isolated: the set
$\{a^+\}$ is open.

## Proof

The successor $a^{++}$ of $a^+$ exists, and $\{a^+\}$ is the open interval
$(a, a^{++})$: a point $z$ with $a < z$ satisfies $z \ge a^+$, and if moreover
$z > a^+$ then $z \ge a^{++}$. $\blacksquare$
