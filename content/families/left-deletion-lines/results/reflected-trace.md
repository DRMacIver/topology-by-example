---
name: The reflected trace in the square
order: 16
status: lean
lean: TopologyByExample.LeftDeletion.Line.square_obstruction
---
## Statement

Suppose the [closed trace](trace.md) $T$ is small at each point.
The set $\{(x,1-x):x\in T\}$ is closed, discrete and uncountable
in $X_{\mathcal I}^2$.

## Proof

The Cantor staircase $c$ satisfies $c(1-x)=1-c(x)$. To see this,
take the maximum of $|c(x)+c(1-x)-1|$ on $[0,1]$. The expression
vanishes on the middle third. On either outer third the recursion
for $c$ bounds it by half the maximum. Thus the maximum is zero.
In particular, reflection preserves the set where $c$ is irrational,
hence also its closure $T$.

The displayed set is ordinarily compact and therefore closed in
the refined square. It is uncountable since $c[T]$ contains every
irrational between $0$ and $1$. To isolate $(x,1-x)$, delete all
of $T$ below $x$ in the first factor and all of $T$ below $1-x$
in the second. Both are allowed deletions. Any surviving pair
$(y,1-y)$ has $y\ge x$ and $1-y\ge 1-x$, so $y=x$. $\blacksquare$
