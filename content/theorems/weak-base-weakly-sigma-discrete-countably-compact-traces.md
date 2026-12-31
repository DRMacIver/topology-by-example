---
name: 'Counting nonisolated points in closed countably compact subspaces'
kind: general
concerns:
  properties: [weakly-first-countable, weakly-sigma-discrete, t-half, countable, countably-compact]
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_closed_cc_half
---
## Statement

In a [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md)
[$T_{1/2}$](../properties/t-half.md) space $X$, every closed
[countably compact](../properties/countably-compact.md) set $K$
contains only [countably many](../properties/countable.md)
nonisolated points of $X$.

## Proof

Let $Y$ be the nonisolated points of $X$ in $K$. These points are
closed singletons by $T_{1/2}$. The whole set $Y$ is closed in $X$
since the isolated points are open. Thus $Y$ is countably compact
and $T_1$. A decreasing weak base restricts to $Y$. Indeed, to test
openness of $U\subseteq Y$ with the restricted sets, test
$U\cup(X\setminus Y)$ in $X$.

Restrict a weakly σ-discrete decomposition to $Y$. Write $D_n$ for
its discrete layers and $F_n=\bigcup_{i<n}D_i$ for their closed initial
segments. The space $Y$ is
[compact](countably-compact-sigma-discrete-imply-compact.md), since
the $D_n$ cover it.

Induct on $n$ to count $F_n$, starting with $F_0=\varnothing$.
Every point of $F_{n+1}\setminus F_n$ is isolated in $F_{n+1}$,
since $F_n$ is closed and $D_n$ is discrete. Thus the nonisolated
points of $F_{n+1}$ lie in the countable set $F_n$.
The [countable trace lemma](weak-base-countable-trace.md) inside
$Y$ with $U=V=Y$ shows $F_{n+1}$ is countable. Their union $Y$ is
therefore countable. $\blacksquare$
