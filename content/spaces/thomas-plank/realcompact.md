---
value: false
status: lean
lean: TopologyByExample.CoverMore.thomas
---
Consider the sequence $(\infty,n)$ along the right edge. For any continuous $f\colon D\to\mathbb R$, fix a row $n$. For each positive integer $k$ only finitely many $x$ satisfy
$$|f(x,n)-f(\infty,n)|\ge 1/k,$$
by continuity at $(\infty,n)$. Excluding these finite sets for all $k$ and all $n$ still leaves a real $x$ with $f(x,n)=f(\infty,n)$ for every $n$. Hence the values along the right edge converge to $f(x,\omega)$.

In a realcompact space any sequence converging under every continuous real-valued function converges in the space itself. Indeed its image under the evaluation map converges coordinatewise, and the map is a closed embedding. But the right-edge sequence converges in the ambient Hausdorff product to the deleted corner, a contradiction. $\blacksquare$
