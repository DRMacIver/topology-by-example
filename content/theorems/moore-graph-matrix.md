---
name: 'Solving finite bipartite matrices by collectionwise Hausdorff reflection'
kind: general
concerns:
  properties: [first-countable, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.MooreGraphs.Matrix.solve
---
## Statement

Assume [$R(\kappa)$](moore-graph-moore-failure.md). Let $L,R$
be sets and $M(x,y)\subseteq\mathbb N^2$ finite for each
$x\in L$ and $y\in R$. A solution on $S\times T\subseteq L\times R$
consists of functions $f:L\to\mathbb N$, $g:R\to\mathbb N$ such
that for $x\in S$ and $y\in T$,
$$
(i,j)\in M(x,y)\ \Longrightarrow\ i<f(x)\ \text{or}\ j<g(y).
$$
If there is a solution whenever $|S|,|T|\le\kappa$, then there
is a solution on $L\times R$.

## Proof

Make a [bipartite graph](../families/moore-graphs/index.md)
on $L\sqcup R$, putting the given matrices from the left
side to the right and leaving all other matrices empty.
Any set of at most $\kappa$ labels is separated by the
cutoffs from a solution on its two parts. Thus
[small closed discrete sets expand](../families/moore-graphs/results/small-expansions.md).

The graph space is [first countable](../families/moore-graphs/values/first-countable.md)
and [Hausdorff](../families/moore-graphs/values/t2.md).
By $R(\kappa)$ it is collectionwise Hausdorff. Expand the
closed discrete set of all vertices. The
[corresponding cutoff](../families/moore-graphs/results/expansions.md)
restricted to the two sides is the desired solution. $\blacksquare$
