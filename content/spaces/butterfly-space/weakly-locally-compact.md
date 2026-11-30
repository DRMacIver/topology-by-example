---
value: false
status: lean
lean: TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
---
We show that $p = (0, 0)$ has no compact neighbourhood. Suppose that $K$ is one. It contains a
bow-tie $B_\varepsilon(0)$ with $\varepsilon > 0$. Let $c = \varepsilon/2$ and let
$R = \{(c, b) : b > 0\}$ be the open vertical half-line above $(c, 0)$.

*$R$ is closed in $X$.* A point of $H$ not in $R$ has a Euclidean neighbourhood missing $R$, which
is a neighbourhood in $X$. A point $(a, 0)$ has a neighbourhood missing $R$: if $a = c$, the bow-tie
$B_1(c)$, which contains no point $(c, b)$ with $b > 0$, since $b < 1 \cdot |c - c| = 0$ fails; if
$a \ne c$, the bow-tie $B_d(a)$ with $d = |c - a|$, whose points $(a', b)$ other than $(a, 0)$ have
$|a' - a| < d$, so $a' \ne c$.

So $K \cap R$ is a closed subset of the compact set $K$, hence compact, and its image in the
Euclidean plane is compact, and so closed there, since
[the topology of $X$ is finer than the Euclidean one](results/finer-than-euclidean.md). For
$0 < t < \varepsilon^2/2$ the point $(c, t)$ lies in $W_\varepsilon(0)$, since
$|c| = \varepsilon/2 < \varepsilon$ and $t < \varepsilon \cdot \varepsilon/2$; so it lies in
$K \cap R$. These points converge to $(c, 0)$ in the Euclidean plane as $t \to 0$, so $(c, 0)$ lies
in the image of $K \cap R$, which contains only points with positive second coordinate. This
contradiction shows that $p$ has no compact neighbourhood. $\blacksquare$
