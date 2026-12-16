---
name: An obstruction to countable covers by Hausdorff subspaces
order: 2
status: lean
lean: TopologyByExample.ScheduledLine.no_cover
---
## Statement

If countably many subspaces of the [branching line](../index.md)
cover it, at least one of them fails to be Hausdorff.

## Proof

Let $(A_n)_{n\ge0}$ be such a cover. Choose a sequence $(n_i)$
in which each natural number occurs infinitely often.
We construct points $(t_i,H_i)$ and upper bounds $B_i>t_i$.
Start at time $0$ with the zero schedule and bound $1$.

At step $i$ consider points $(t,H)$ with
$$
t_i<t<B_i,\qquad H(u)=H_i(u)\quad(u\le t_i).
$$
There is always such a point, by following the schedule $H_i$.
Choose $(t_{i+1},H_{i+1})$ from these points, taking one in $A_{n_i}$
if possible. Choose $B_{i+1}$ strictly between $t_{i+1}$ and $B_i$.

Let $L=\sup_i t_i$. Since the times increase strictly and the
bounds decrease strictly, $t_i<L<B_i$ for all $i$.
For each $r\in\mathbb R$ define $F_r$ by taking the eventual values
of $H_i$ below $L$, the value $r$ at $L$, and zero above $L$.
Indeed for $u<L$ some $t_i$ exceeds $u$, and all subsequent histories
agree with $H_i$ through $t_i$. This also gives the required gap
to the right of $u$, by using the gap for $H_i$ and stopping at
$t_i$ if necessary. The gap condition at and above $L$ holds by
definition.

The points $b_{F_r}(L)$ are distinct as $r$ varies. Choose two of
them in the same $A_n$, possible since the reals are uncountable.
These points satisfy the selection conditions at every step.
Consequently whenever $n_i=n$, the point $(t_{i+1},H_{i+1})$
belongs to $A_n$. Along these infinitely many steps the times
tend to $L$, and the chosen points lie on both branches at their
respective times. By continuity they converge in $A_n$ to both
points at time $L$. Hence $A_n$ is not Hausdorff. $\blacksquare$
