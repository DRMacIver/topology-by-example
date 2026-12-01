---
name: Maximal convex subsets of a linearly ordered set
kind: general
status: lean
lean: TopologyByExample.BookOrderTopology.convex_component_spec
references:
  - {source: steen-seebach-2e, locator: 'Example 39, items 1–2, p. 66'}
---
## Statement

Let $X$ be a linearly ordered set, $S\subseteq X$ and $x\in S$. A subset
is *order-convex* if it contains every point between any two of its points.
The set
$$C_S(x)=\{y\in X:[\min\{x,y\},\max\{x,y\}]\subseteq S\}$$
is an order-convex subset of $S$ containing $x$. Every order-convex subset
of $S$ containing $x$ is contained in $C_S(x)$.

## Proof

The defining interval contains $y$, so $C_S(x)\subseteq S$, and
$x\in C_S(x)$ because $x\in S$. If $a,b\in C_S(x)$ and $a\leq z\leq b$,
the interval joining $x$ to $z$ lies in the union of the intervals joining
$x$ to $a$ and $x$ to $b$. Both lie in $S$, so $z\in C_S(x)$.
Finally, if an order-convex set $T\subseteq S$ contains $x$ and $y$, it
contains the whole interval joining them. Thus $y\in C_S(x)$.
$\blacksquare$
