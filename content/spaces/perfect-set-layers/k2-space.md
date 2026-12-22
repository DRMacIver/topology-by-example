---
value: false
status: lean
lean: TopologyByExample.PerfectSetLayers.not_compactlyGeneratedSpace
---
The set $C$ is not closed in $X$, since the sets $P_d$ are uncountable. Let $f\colon K\to X$ be a continuous map on a compact Hausdorff space $K$. We
show that $f^{-1}(C)$ is closed, so that $X$ is not a $k_2$-space.

Let $u$ be in the closure of $f^{-1}(C)$, and let $\mathcal F$ be an ultrafilter on $K$ which converges to $u$ and contains $f^{-1}(C)$.
The image of $\mathcal F$ under $f$ contains $C$, so it converges in the compact space $C$ to some $a\in C$. Let $V$ be a closed neighbourhood of
$u$. The set $f(V)$ is compact, so $f(V)\cap C$ is closed in $C$ by (4) in the description. It belongs to the image of $\mathcal F$, so
it contains $a$. Thus every closed neighbourhood of $u$ meets the closed set $f^{-1}(a)$. Since $K$ is regular, $u\in f^{-1}(a)$, and
$f(u)=a\in C$. $\blacksquare$
