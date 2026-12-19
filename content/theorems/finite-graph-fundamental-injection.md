---
name: Injective maps of finite connected graphs induce injections on fundamental groups
kind: general
concerns: {properties: [cw-complex, compact, connected, weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, finite-fundamental-group]}
status: lean
lean: TopologyByExample.GraphRecognition.graph_fundamental
---
## Statement

Let $G$ be a nonempty finite connected graph and $e:G\to X$ a
continuous injection. Suppose either that $X$ is
[weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md), or that it has
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $e_*:\pi_1(G,x)\to\pi_1(X,e(x))$ is injective for every $x\in G$.

## Proof

Suppose two loops at $x$ become homotopic relative to their endpoints
in $X$. Use $e$ on $G$ and the homotopy on a disjoint copy of the square.
The resulting domain is compact Hausdorff and first countable, since
$G$ is [metrizable](cw-complex-compact-implies-metrizable.md).
By [compact factorisation](curve-compact-factor.md) this map factors
through a compact Hausdorff space $K$ of dimension at most one mapping
injectively to $X$. Thus the map $i:G\to K$ is injective and the lifted
homotopy still satisfies all four boundary conditions.

Choose a [left inverse up to homotopy](finite-graph-homotopy-retract.md)
$r:K\to G$. The loops have equal classes after applying $(r\circ i)_*$.
The homotopy from $r\circ i$ to the identity
traces a path from $r(i(x))$ to $x$. Composing $(r\circ i)_*$ with
change of base point along this path gives the identity. Hence the
original classes are equal. $\blacksquare$
