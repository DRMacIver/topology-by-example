---
name: 'Shrinking countable witnesses in a W-space'
kind: general
concerns:
  properties: [w-space]
status: lean
lean: TopologyByExample.WSpace.decreasing_witnesses
---
## Statement

In a [$W$-space](../properties/w-space.md), let $P$ be a property
of sets inherited by supersets. Suppose every neighbourhood of $x$
contains a countable set with property $P$. Then there are decreasing
countable sets $B_n$ with property $P$ such that each neighbourhood
of $x$ contains some $B_n$.

## Proof

Fix a winning neighbourhood strategy at $x$. After each finite history
$s$, choose a countable set $E_s$ with property $P$ inside the next
move. Start with $D_0=\varnothing$. Form $D_{n+1}$ by adjoining to
$D_n$ all $E_s$ for finite histories in $D_n$. Each stage is countable,
so $D=\bigcup_n D_n$ is countable. Every finite history in $D$ lies
in some $D_n$, hence its $E_s$ lies in $D$.

For every neighbourhood $V$ of $x$, some $E_s$ with history in
$D$ lies inside $V$. Otherwise the second player can always reply
in $E_s\setminus V$, producing a play that fails to converge.
Thus each $V\cap D$ has property $P$.

The neighbourhoods of $x$ traced on $D$ have a countable base by the
[finite histories argument](w-space-locally-countable-implies-first-countable.md).
Indeed, the moves after histories in $D$, intersected with $D$,
form such a base by the same argument of replying outside $V$.
Take successive finite intersections of the base members for $B_n$. $\blacksquare$
