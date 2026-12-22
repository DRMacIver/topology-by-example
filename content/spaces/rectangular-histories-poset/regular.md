---
value: false
status: lean
lean: TopologyByExample.Rectangles.not_regular_X
---
## Proof

The set $U$ of points $(h, f, r)$ for which the first coordinate of $h$ is positive is an upper set, so it is open. It is neither empty nor the whole space. Let $x \in U$. If $X$ were regular, there would be a closed neighbourhood $F$ of $x$ with $F \subseteq U$. Then $F$ and $X \setminus U$ would be disjoint nonempty closed sets, contradicting that $X$ is [ultraconnected](ultraconnected.md). $\blacksquare$
