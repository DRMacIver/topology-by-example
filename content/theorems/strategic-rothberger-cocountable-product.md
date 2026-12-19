---
name: A Rothberger strategy on a product from two distinguished points
kind: general
status: lean
lean: TopologyByExample.CoverGames.strategic_prod_of_cocountable
concerns:
  properties: [strategically-rothberger]
---
## Statement

Suppose $p\in X$ and $q\in Y$ are points all of whose open neighbourhoods
in their respective spaces have countable complement. Then the
[product](../operators/product.md) $X\times Y$ is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

In the first inning choose a member containing $(p,q)$. It contains
a rectangle $U\times V$ of open neighbourhoods of $p$ and $q$.
Every point left over lies on one of the lines
$$
\{x\}\times Y \quad(x\in X\setminus U),\qquad
X\times\{y\} \quad(y\in Y\setminus V).
$$
There are at most countably many such lines. Assign each an infinite
set of later innings, disjoint from those assigned to the others.

In the first inning for $\{x\}\times Y$, cover $(x,q)$. The trace
of the chosen open set on this line contains all but countably many
points. List the remaining points and cover them one at a time on
subsequent innings for this line. Use $(p,y)$ in the same way for
$X\times\{y\}$. Make an arbitrary choice in any unused inning.

Fix all choices of sets, schedules and lists in advance for each
possible history. Each move then depends only on the covers so far,
and every point is eventually covered. $\blacksquare$
