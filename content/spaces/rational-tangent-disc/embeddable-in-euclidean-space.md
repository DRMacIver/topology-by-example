---
value: true
status: lean
lean: TopologyByExample.EuclideanEmbeddable.rationalTangent
---
Since the space is [completely metrizable](completely-metrizable.md), fix a compatible metric $d$. On the closed discrete rational boundary $A$, assign distinct integer labels and extend them to a continuous real function $g$ on the space by Tietze's theorem. Add two coordinates to the usual plane coordinates, namely $g(x)$ and the distance from $(x,g(x))$ to the graph of $g|_A$ in the product maximum metric.

The resulting continuous injection already has continuous inverse above the open half-plane. At $a\in A$, suppose $|g(x)-g(a)|<1/2$ and the distance coordinate is less than $\varepsilon<1/2$. Some graph point $(b,g(b))$ lies within $\varepsilon$ of $(x,g(x))$. Then the integer labels of $a$ and $b$ differ by less than one, so $a=b$ and $d(x,a)<\varepsilon$. This proves continuity of the inverse also at the boundary. $\blacksquare$
