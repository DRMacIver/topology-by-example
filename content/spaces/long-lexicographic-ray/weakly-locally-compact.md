---
value: true
status: lean
lean: TopologyByExample.LongLexicographicRayProfile.weaklyLocallyCompactSpace
---
## Proof

As shown on the [connected](connected.md) page, $L$ is a conditionally complete linear order with the order topology, so every closed interval $[a, b]$ in $L$ is compact. Because $L$ has least element $(0, m)$ and no greatest element, every point $p \in L$ has some $q > p$; if $p = (0, m)$ then $[(0, m), q]$ contains the open neighbourhood $\{x \in L : x < q\}$ of $p$, and if $p > (0, m)$ then $[(0, m), q]$ contains the open neighbourhood $\{x \in L : (0, m) < x < q\}$ of $p$. Thus every point of $L$ has a compact neighbourhood. $\blacksquare$
