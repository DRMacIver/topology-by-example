---
value: false
status: lean
lean: TopologyByExample.CantorCofiniteArcs.not_fSpace
---
Because the Cantor function $f$ is continuous in the Euclidean topology on $I$ and locally constant on each connected gap $G(y)$, it is constant on each gap $G(y)$ and therefore continuous as a map $f : X \to \mathbb{R}$. Define $h : \mathbb{R} \to \mathbb{R}$ by $h(y) = (y - 1/2)\sin(1/(y - 1/2))$ for $y \ne 1/2$ and $h(1/2) = 0$. Since $|h(y)| \le |y - 1/2|$, the function $h$ is continuous on $\mathbb{R}$. Put $g_1(x) = \max(0, h(f(x)))$ and $g_2(x) = \max(0, -h(f(x)))$; both are continuous real-valued functions on $X$ with disjoint cozero sets.

We show that $1/3$ lies in the closure in $X$ of both cozero sets. Let $U$ be an open neighbourhood of $1/3$ in $X$. Then $U$ is open in the Euclidean topology on $I$, so $(1/3 - r, 1/3] \subseteq U$ for some $r > 0$. For $n$ large enough that $s_n = (1 - 3^{-(n+1)})/3$ satisfies $1/3 - r < s_n < 1/3$, we have $f(s_n) = 1/2 - 2^{-(n+2)}$ and $f(1/3) = 1/2$. By the intermediate value theorem applied to $f$ on $[s_n, 1/3]$, the image $f([s_n, 1/3])$ contains $[1/2 - 2^{-(n+2)}, 1/2]$, on which $h$ takes both strictly positive and strictly negative values. Thus $U$ meets both cozero sets, so their closures share the point $1/3$ and $X$ is not an F-space. $\blacksquare$
