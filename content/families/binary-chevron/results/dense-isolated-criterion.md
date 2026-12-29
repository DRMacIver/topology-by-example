---
name: When the isolated nodes are dense
status: lean
lean: TopologyByExample.BinaryChevron.denseIsolated_iff
order: 4
---
## Statement

The isolated nodes are dense if and only if the tests prescribe prefixes
or every coordinate has only finitely many predecessors.

## Proof

In a basic neighbourhood $N(x,F)$ restrict $x$ to the initial segment
$$
D=\bigcup_{i\in F}\{j\in I:j\leq i\}.
$$
The restriction passes every test in $F$ and does not strictly extend
$x$. With prefix tests it is [isolated](isolated.md), since $D$ is
empty or has greatest element $\max F$. If every coordinate has only
finitely many predecessors, $D$ is finite, so the restriction is isolated
with either choice of tests.

Conversely, suppose the tests prescribe single bits and some $i$ has
infinitely many predecessors. The nodes taking the value one at $i$
form a nonempty open set. Their domains are all infinite, so
[none is isolated](isolated.md). $\blacksquare$
