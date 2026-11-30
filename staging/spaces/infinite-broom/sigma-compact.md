---
value: true
status: lean
lean: TopologyByExample.InfiniteBroom.sigmaCompactSpace
---
Each bristle $L_n$ is compact, being the image of $[0, 1]$ under the continuous map
$t \mapsto (t, t/(n + 1))$. Each segment
$$S_n = \bigl[\tfrac12 + \tfrac{1}{n + 1}, 1\bigr] \times \{0\}$$
is compact (possibly empty), and it lies in $(1/2, 1] \times \{0\}$. Every $x > 1/2$ satisfies
$x \ge 1/2 + 1/(n + 1)$ for some $n$, so the sets $S_n$ cover $(1/2, 1] \times \{0\}$. Hence
$$B = \bigcup_{n \in \mathbb{N}} (L_n \cup S_n)$$
is a union of countably many compact sets. $\blacksquare$
