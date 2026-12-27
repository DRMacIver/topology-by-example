---
name: 'A countable cover by affine graphs'
order: 26
when: [splits]
status: lean
lean: TopologyByExample.BernsteinGroup.affine_cover
---
## Statement

Suppose $X$ splits every [eligible closed relation](../index.md).
For every self-homeomorphism $h$ of $X$ there is a countable
$B\subseteq V$ such that for each $x\in X\setminus B$,
$$
h(x)=qx+b\qquad\text{for some } q\in\mathbb Q,\ b\in B.
$$

## Proof

Let $R$ be the closure of the graph in $V^2$. For $x\in X$ the only
point of $R$ over $x$ is $(x,h(x))$. Indeed, any $y\ne h(x)$ can be
separated from $h(x)$ by disjoint neighbourhoods, and continuity of
$h$ then gives a neighbourhood of $(x,y)$ missing the graph.

Consider the maps $(x,y)\mapsto x$ and $(x,y)\mapsto y-qx$
for rational $q$. If no countable set of values sufficed to cover $R$,
the [closed remainder](varying-core.md) would be a nonempty complete
metric space on which none of these maps is locally constant anywhere.
By [simultaneous avoidance](avoid-tests.md) that remainder would be an
eligible closed relation. It cannot split, since a pair over a point
of $X$ has second coordinate in $X$. Thus some countable $B$ suffices.
At $(x,h(x))$ with $x\notin B$ this gives $h(x)-qx\in B$ for some $q$. $\blacksquare$
