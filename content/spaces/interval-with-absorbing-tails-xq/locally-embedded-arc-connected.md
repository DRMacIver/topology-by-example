---
value: false
status: lean
lean: TopologyByExample.IntervalAbsorbingTails.not_locallyEmbeddedArcConnected
---
Every open neighbourhood $V$ of $0$ is Euclidean-open and therefore contains an interval $(-r, r)$ with $r > 0$. Choosing $n \in \mathbb{N}$ with $\frac{21}{10} p_n < r$ puts both $a_n = \frac{9}{10} p_n$ and $b_n = \frac{21}{10} p_n$ inside $V$. An embedded arc in $V$ from $a_n$ to $b_n$ would compose with the inclusion $V \hookrightarrow [-1, 1]$ to give an embedded arc in the whole space from $a_n$ to $b_n$, which is impossible since [no embedded arc joins $a_n$ to $b_n$](embedded-arc-connected.md). Hence $0$ has no open neighbourhood connected by embedded arcs. $\blacksquare$
