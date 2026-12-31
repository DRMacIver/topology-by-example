---
name: Simultaneous limits from the fourth amalgamation property in a countable power
kind: general
concerns:
  properties: [alpha-4]
  operators: [countable-power]
status: lean
lean: TopologyByExample.Alpha.Joint.of_finite
---
## Statement

Suppose the [countable power](../operators/countable-power.md)
of $X$ has [$\alpha_4$](../properties/alpha-4.md).
Let $S\subseteq X$ and let $A\subseteq X$ be countable.
If every finite subset of $A$ consists of limits of a single
infinite subset of $S$, then all of $A$ consists of limits of
one infinite subset of $S$.

Here $x$ is a limit of a set $T$ if every neighbourhood of $x$
contains all but finitely many members of $T$.

## Proof

The empty case is immediate. Otherwise write $A=\{x_0,x_1,\ldots\}$,
allowing repetitions. Choose an infinite $T_n\subseteq S$
converging to $x_0,\ldots,x_n$. Thin the $T_n$ to disjoint countably
infinite sets by visiting each index infinitely often and choosing
a new point each time.

For $t\in T_n$ let $f_n(t)$ have its first $n+1$ coordinates equal
to $t$, and let its remaining coordinates agree with
$x=(x_0,x_1,\ldots)$. Then $f_n[T_n]$ is countably infinite and
converges to $x$, as is seen on each finite list of coordinates.

By $\alpha_4$ some countably infinite set converging to $x$ meets
infinitely many of these rows. Choose $f_n(t_n)$ from the intersection
with each row it meets. The points $t_n$ are distinct. For any $k$
all but finitely many selected points have $k$th coordinate $t_n$,
so the set of $t_n$ converges to $x_k$. $\blacksquare$
