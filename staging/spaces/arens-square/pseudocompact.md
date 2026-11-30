---
value: false
status: lean
lean: TopologyByExample.ArensSquare.not_pseudocompactSpace
---
The height $p \mapsto p_y$ is continuous on $X$, since every $U_\varepsilon(q)$ lies within
$\varepsilon$ of the height of $q$. The space is [countable](countable.md), so the set of heights of its points
is countable, and there is $s \in (0, 1)$ that is not the height of any point. Then
$$f(p) = \frac{1}{p_y - s}$$
is a continuous real function on $X$. It is unbounded: for every $n \ge 1$ there is a rational
$b$ with $s < b < s + 1/n$ and $b < 1$, and a point $(a, b) \in S$, at which $f$ exceeds $n$.
$\blacksquare$
