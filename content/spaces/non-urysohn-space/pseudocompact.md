---
value: true
status: lean
lean: TopologyByExample.NonUrysohn.instPseudocompactSpace
---
Let $f : X \to \mathbb{R}$ be continuous. We show that $f$ is bounded.

*Near the poles.* By continuity at $a$ there is $N_a$ with $|f - f(a)| < 1$ on
$A_{N_a}$, and likewise $N_b$ with $|f - f(b)| < 1$ on $B_{N_b}$. Let $N$ be the larger
of $N_a$ and $N_b$, and $U = A_N \cup B_N$. Then $f$ is bounded on $U$, so also on
$\overline{U}$, since $f(\overline{U}) \subseteq \overline{f(U)}$. For $n \ge N$ the point
$c_n$ lies in $\overline{U}$: each of its basic neighbourhoods $C_{n,M}$ contains
$x_{n,M} \in A_N$.

*The first columns.* For each $n$ the $n$-th column $K_n$ is compact: the sequences
$(x_{n,m})_m$ and $(y_{n,m})_m$ converge to $c_n$, since $C_{n,M}$ contains their terms
from $M$ on, and a convergent sequence together with its limit is compact. So
$K_0 \cup \dots \cup K_{N-1}$ is compact, and $f$ is bounded on it.

Every point of $X$ lies in $\overline{U}$ or in some $K_n$ with $n < N$: the poles lie in
$U$, the point $c_n$ lies in $\overline{U}$ if $n \ge N$ and in $K_n$ otherwise, and
$x_{n,m}$ and $y_{n,m}$ lie in $U$ if $n \ge N$ and in $K_n$ otherwise. So $f$ is
bounded, and $X$ is [pseudocompact](../../properties/pseudocompact.md).
$\blacksquare$
