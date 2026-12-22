---
value: false
status: lean
lean: TopologyByExample.Rectangles.not_baire_X
---
## Proof

Write $h_1$ for the first coordinate of $h$, and for $n \in \mathbb{N}$ let $U_n = \{(h, f, r) : h_1 > n\}$. If $x \le y$ and $x \in U_n$, then $y \in U_n$, so $U_n$ is open. We show that it is dense. Let $V$ be open and $x = (h, f, r) \in V$. Let $h'$ be the coordinatewise maximum of $h$ and $(n + 1, 0)$. Then $x \le (h', f, r)$, so $(h', f, r) \in V \cap U_n$. No point has $h_1 > n$ for every $n$, so $\bigcap_n U_n = \emptyset$. Since $X$ is nonempty, it is not a Baire space. $\blacksquare$
