---
value: false
status: lean
lean: TopologyByExample.ArensFortTriangle.not_compactlyGeneratedSpace
---
*Compact sets containing no $q_i$.* Let $K\subseteq E\cup\{p\}$ be compact. We show that $K$ is finite. Otherwise
$K\cap E$ contains an infinite set $T$ that lies in one column, or that lies in one $E_i$ and meets every column in a
finite set. Then $(E\setminus T)\cup\{p\}$ is open. This set and the singletons of the points of $T$ cover $K$, but no
finite subfamily does.

*A test set.* The set $C=X\setminus\{p\}$ is not closed. Let $f:K\to X$ be a continuous map from a compact Hausdorff
space. We show that $f^{-1}(C)$ is closed. Let $f(t)=p$. As $K$ is regular, $t$ has a closed neighbourhood $N$ with
$f(N)\subseteq E\cup\{p\}$. The set $f(N)$ is compact and therefore finite, so $f(N)\cap E$ is closed, as [$X$ is
T₁](t1.md). Hence $N\setminus f^{-1}(f(N)\cap E)$ is a neighbourhood of $t$ on which $f$ is constant with value $p$.

Thus $C$ passes every test but is not closed. $\blacksquare$
