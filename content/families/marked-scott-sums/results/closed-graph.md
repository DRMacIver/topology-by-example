---
name: The closed graph of the supports
status: lean
lean: TopologyByExample.MarkedScottSum.isClosed_graph
order: 2
---
## Statement

For each $n$ the set $\{(x,a)\in C^2:a\in L_n(x)\}$ is closed.

## Proof

The maps $c$ and $t_i$ are continuous since each output bit uses only
finitely many input bits. In particular all the [leaf maps](leaves.md)
are continuous.

First consider the relation $R(x,y)$ saying that $y=c(x)$ or
$y=t_i(x)$ for some $i$. If it fails, take $k$ such that
$y\notin[c(x)]_k$. This excludes the centre and all terms with $i\ge k$
throughout a neighbourhood of $(x,y)$. The graphs of the finitely many
remaining terms are closed, so the neighbourhood can be shrunk to miss
these too.

At depth zero the graph is the diagonal. Given the assertion at depth
$n$, the triples $(x,y,a)$ with $R(x,y)$ and $a\in L_n(y)$ form a
closed subset of $C^3$. Its projection onto the first and third
coordinates is compact, hence closed. This projection is the graph at
depth $n+1$. $\blacksquare$
