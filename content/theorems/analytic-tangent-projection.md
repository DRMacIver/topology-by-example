---
name: 'Lifting parameter directions at a common fibre'
kind: general
status: lean
lean: TopologyByExample.JonesAdditive.Parameters.choose
---
## Statement

Let $S\subseteq\mathbb R^n\times\mathbb R^n$ and let $U$ be a
neighbourhood of zero in $\mathbb R^n$. There exists $t\in U$ such
that for every $(z,t)\in S$ and $u\in\mathbb R^n$ there is a vector
$v$ with $(v,u)$ an [analytic tangent vector](countable-analytic-critical-values.md)
to $S$ at $(z,t)$.

## Proof

Take an open box about zero inside $U$ and choose the coordinates
of $t$ in order. At step $i$ restrict $S$ by requiring that the
parameter coordinates before $i$ have their chosen values. On this
restricted set take the points where the $i$th parameter projection
has zero differential along all analytic tangent vectors to the
restricted set. Passing to this smaller set only shrinks the tangent
spaces. By [countability of critical values](countable-analytic-critical-values.md),
the projection takes only countably many values there. Choose
$t_i$ in the corresponding interval of the box avoiding those values.

At any final point $(z,t)$, each step supplies an analytic tangent
vector to the restriction at that step, hence to $S$, with nonzero
$i$th parameter component. Its earlier parameter components vanish
by the equations fixing them. These parameter vectors form a
triangular basis. Linear combinations of the corresponding tangent
vectors therefore lift any $u$. For $n=0$ the zero vector suffices.
$\blacksquare$
