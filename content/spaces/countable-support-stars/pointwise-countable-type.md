---
value: false
status: lean
lean: TopologyByExample.CountableSupportStars.not_pointwiseCountableType
---
Let $K$ be a compact set containing $q$. As in the proof of
[countability of compact sets](compact-sets-countable.md), the set
$$
C=\{0\}\cup\{t:d_t\in K\}\cup\bigcup_{p_S\in K} S
$$
is countable. Given any sequence of open neighbourhoods of $K$,
each omits only countably many $d_t$. Choose $t$ outside $C$ with
$d_t$ in every one of them. The set consisting of $q$, every
$d_u$ with $u\ne t$ and every $p_S$ in $K$ is open and contains
$K$. It contains no member of the sequence. Thus no such $K$ has
countable character. $\blacksquare$
