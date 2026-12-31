---
name: 'Regular open neighbourhoods in a locally separable W-space'
kind: general
concerns:
  properties: [w-space, locally-separable, semiregular]
status: lean
lean: TopologyByExample.WSpace.regular_open_sequence
---
## Statement

In a [locally separable](../properties/locally-separable.md)
[$W$-space](../properties/w-space.md), each point has a countable
family of [regular open](../properties/semiregular.md)
neighbourhoods such that every regular open neighbourhood contains
one of them.

## Proof

Fix $x$. Choose a countable set $D$ dense in a neighbourhood of
$x$. There are only countably many finite histories of replies
from $D$. For each such history let $U$ be the next move in a
winning strategy at $x$ and put $B=U\cap D$.

Every neighbourhood $V$ of $x$ contains some $B$. Otherwise we
could play from $D$ outside $V$ at every turn, contrary to
convergence to $x$.

Since $D$ is dense in a neighbourhood of $x$, the open set
$\operatorname{int} U\cap\operatorname{int}\overline D$ is a
neighbourhood of $x$ contained in $\overline B$. Hence
$\operatorname{int}\overline B$ is a regular open neighbourhood
of $x$. If $V$ is regular open and $B\subseteq V$ then
$\operatorname{int}\overline B\subseteq
\operatorname{int}\overline V=V$. $\blacksquare$
