---
value: true
status: lean
lean: TopologyByExample.RationalTips.preconnected
---
Let $f$ be a continuous real function. Every neighbourhood of
$g_{x,0}$ contains the whole fibre over $x$. Consequently every open
interval about $f(g_{x,0})$ contains the image of this fibre.
Thus $f=h\circ p$, where $h(x)=f(g_{x,0})$ is continuous.

In particular the characteristic function of any clopen set $U$
is constant on fibres. Hence $U=p^{-1}(V)$ with $V=\{x:g_{x,0}\in U\}$
clopen in the real line. The real line is
[path connected](../real-line/path-connected.md) and hence
[connected](../../theorems/path-connected-implies-connected.md).
Thus $V$ is empty or all of $\mathbb R$, so $U$ is empty or the
whole space. $\blacksquare$
