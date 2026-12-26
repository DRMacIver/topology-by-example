---
name: Controlling small arcs by their limiting set
kind: general
concerns:
  properties: [contractible, t2, path-connected]
  spaces: [circle]
status: lean
lean: TopologyByExample.ContinuumArcs.eventually_subset
---
## Statement

Let $X$ be a [contractible](../properties/contractible.md)
[Hausdorff](../properties/t2.md) space containing no
[circle](../spaces/circle/index.md). Write $[x,y]$ for the
[unique arc](no-circle-unique-arcs.md) between two distinct points, and
$[x,x]=\{x\}$. For $x\in X$ put
$$
 D(x)=\bigcap_{V\ni x}\overline{\bigcup_{y\in V}[x,y]},
$$
where $V$ ranges over neighbourhoods of $x$. For every open set $U$
containing $D(x)$, all arcs $[x,y]$ with $y$ sufficiently close to $x$
lie in $U$.

## Proof

Fix a homotopy $H$ from the identity to the constant map at $x$.
For example, follow a contraction by the reverse of the track of $x$.
Every track $H(I\times\{y\})$ contains $[x,y]$ by
[arc extraction](hausdorff-path-contains-arc.md) and uniqueness.

Let $F$ be the closure in $X^2$ of the set of pairs $(y,z)$ with
$z\in[x,y]$. By the neighbourhood basis of the product,
$(x,z)\in F$ exactly when $z\in D(x)$. The set
$$
 \{(t,y)\in I\times X\mid H(t,y)\in U\text{ or }(y,H(t,y))\notin F\}
$$
is open and contains $I\times\{x\}$. Compactness of $I$ gives a
neighbourhood $V$ of $x$ such that the same set contains $I\times V$.
For $y\in V$, each point of $[x,y]$ occurs on the track and with $y$
belongs to $F$, so it belongs to $U$. $\blacksquare$
