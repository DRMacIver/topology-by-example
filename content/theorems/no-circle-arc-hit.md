---
name: Lower semicontinuity of arcs in a contractible space without circles
kind: general
concerns:
  properties: [contractible, t2, path-connected]
  spaces: [circle]
status: lean
lean: TopologyByExample.ContinuumArcs.isOpen_hit
---
## Statement

Let $X$ be a [contractible](../properties/contractible.md)
[Hausdorff](../properties/t2.md) space containing no
[circle](../spaces/circle/index.md).
Write $[x,y]$ for the unique arc from $x$ to $y$, with $[x,x]=\{x\}$.
If $U$ is open in $X$, then
$$
 \{(x,y)\in X^2\mid [x,y]\cap U\ne\emptyset\}
$$
is open in $X^2$.

## Proof

Contractibility supplies paths. Every path with distinct endpoints
[contains an arc between them](hausdorff-path-contains-arc.md),
and [that arc is unique](no-circle-unique-arcs.md). Thus $[x,y]$ misses $U$
exactly when a path in $X\setminus U$ joins $x$ to $y$. This also holds
when $x=y$, by the constant path. The
[path relation in a closed subset](no-circle-closed-path-relation.md)
is closed in $X^2$, so its complement is open. $\blacksquare$
