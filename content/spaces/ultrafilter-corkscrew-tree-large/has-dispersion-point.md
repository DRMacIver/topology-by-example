---
value: false
status: lean
lean: TopologyByExample.UltrafilterCorkscrewTree.not_hasDispersionPoint
---
Let $p\in X$. Going from a child node $(w,q)$ to $w$ repeatedly, we reach stage $0$ after finitely many steps. Let $A(p)$ be the finite set of the points that occur when we start at $p$, including $p$ itself, and let $Y=X\setminus A(p)$. The set $D$ of all $n$ with $a_n\in Y$ is cofinite. If $w\in Y$, then no child of $w$ is in $A(p)$, so $c_w$ maps $H_{\mathcal U}\setminus\{r_n:n\notin D\}$ into $Y$.

Let $f\colon Y\to\mathbb R$ be continuous. As in the proof that $X$ is [strongly connected](strongly-connected.md), $f(w)$ is the limit of $f(a_n)$ along $\mathcal U$ for every $w\in Y$. So $f$ is constant. Hence $Y$ is a connected set with more than one point, and $p$ is not a dispersion point. $\blacksquare$
