---
property: weakly-locally-compact
value: true
status: lean
lean: TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
---
Let $x \in X$. If some $a \in X$ satisfies $a < x$, the closed ray $[a, \to)$ contains the open
ray $(a, \to)$, which is an open set containing $x$, so $[a, \to)$ is a neighbourhood of $x$; and
[closed rays are compact](../results/closed-rays-compact.md). Otherwise $x$ is the least element
of $X$, so $[x, \to) = X$ is a compact neighbourhood of $x$, again because
[closed rays are compact](../results/closed-rays-compact.md). $\blacksquare$
