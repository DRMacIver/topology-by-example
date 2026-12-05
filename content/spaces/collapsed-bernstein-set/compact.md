---
value: false
status: lean
lean: TopologyByExample.CollapsedBernstein.not_compactSpace
---
## Proof

Suppose the quotient were compact. The collapsed closed discrete subset $D$ of
[Bernstein’s connected set](../bernstein-connected-set/index.md) is countable, and its open
complement in the metrizable Bernstein set is a countable union of closed sets $F_n$ disjoint from
$D$. Each image $q(F_n)$ has saturated preimage $F_n$, so it is closed and hence compact in the
quotient. Since $q$ restricts to an open embedding on the complement of $D$, every $F_n$ is
compact in the Bernstein set. Covering $D$ by its countably many singletons would then exhibit
Bernstein’s connected set as $\sigma$-compact, contradicting that
[it fails to be $\sigma$-compact](../bernstein-connected-set/sigma-compact.md). $\blacksquare$
