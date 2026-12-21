---
value: false
status: lean
lean: TopologyByExample.FortissimoGraph.not_generated
---
## Proof

The vertex space $F$ is closed since its complement consists of isolated
edges. Every open subset of $F$ is the trace of its open star. The
ordinal vertices $A=F\setminus\{p\}$ fail to be closed since each
neighbourhood of $p$ contains all but countably many of them.

For any continuous map $f$ from a compact Hausdorff space $K$ into the
graph, the intersection $F\cap f(K)$ is compact. It is finite by
[anticompactness of the Fortissimo space](../../families/fortissimo-spaces/values/anticompact.md).
Consequently $A\cap f(K)$ is a finite set of closed points, and
$f^{-1}(A)=f^{-1}(A\cap f(K))$ is closed. $\blacksquare$
