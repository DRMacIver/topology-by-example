---
value: false
status: lean
lean: TopologyByExample.ErdosNormExtension.not_countableDenseHomogeneousSpace
---

The points $p$ and $g(0)$ are the only two distinct points of $Y$ that
[no clopen set separates](homogeneous.md), so every self-homeomorphism of $Y$
maps the set $\{p, g(0)\}$ onto itself. Since $Y$ has
[no isolated point](has-isolated-point.md), the set $Y \setminus \{p, g(0)\}$ is
dense and open; being separable and metrizable, it contains a countable set $D$
dense in $Y$. Both $D$ and $D \cup \{p\}$ are countable dense subsets of $Y$. A
self-homeomorphism carrying $D$ onto $D \cup \{p\}$ would map some point of $D$,
necessarily outside $\{p, g(0)\}$, to $p$, which is impossible. $\blacksquare$
