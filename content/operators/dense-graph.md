---
name: Graph on a dense set
arity: 1
lean: TopologyByExample.DenseGraph.onDense {arg1}
notation: 'G({arg1})'
phrase: the graph on a dense set in {arg1}
---
## Definition

In a separable space $X$, fix a countable dense subset $S$. If some countable
subset of $X$ contains, for each point $x$ of $X$, a sequence converging to $x$,
take such a subset for $S$. If $X$ is not separable, put $S=X$. For each ordered pair of distinct points $a,b$ in $S$ take
countably many disjoint copies of the real line. Regard each copy as the
interior of an edge from $a$ to $b$, with coordinate $t$ increasing from
$-\infty$ to $+\infty$.

The **graph on a dense set** $G(X)$ consists of $X$ together with these edge
interiors, each of which is open with its usual topology. For open $U$ in $X$
and $r>0$, take the following tube.

* Include every vertex in $U$.
* Include the whole of each edge whose two ends are in $U$.
* On each edge with only its initial vertex in $U$ include $t<-r$.
  On each edge with only its terminal vertex in $U$ include $t>r$.

These tubes with $x\in U$ form a neighbourhood base at a vertex $x$.
