---
name: Pseudocompact σ-compact spaces and the Stone–Čech compactification
kind: general
status: lean
lean: TopologyByExample.surjective_stoneCechUnit
---
## Statement

For a space $X$ let $C(X,[0,1])$ be the set of continuous maps $X\to[0,1]$, let $e\colon X\to[0,1]^{C(X,[0,1])}$ be the map with $e(x)(f)=f(x)$, and let $\beta X$ be the closure of $e(X)$. The space $\beta X$ is compact and Hausdorff, and [every continuous map from $X$ to a compact Hausdorff space extends uniquely over $\beta X$](stone-cech-evaluation-extension.md). For [Tychonoff](../properties/tychonoff-space.md) $X$ it is the [Stone–Čech compactification](../glossary/stone-cech-compactification.md) of $X$.

If $X$ is [pseudocompact](../properties/pseudocompact.md) and [σ-compact](../properties/sigma-compact.md), then the canonical map $e\colon X\to\beta X$ is surjective.

## Proof

Let $X=\bigcup_nK_n$ with $K_n$ compact for $n\ge0$, and suppose that some $p\in\beta X$ is not in $e(X)$. The sets $e(K_n)$ are compact, hence closed in $\beta X$, and they do not contain $p$. So for each $n$ there is a continuous function $g_n\colon\beta X\to[0,1]$ with $g_n(p)=0$ and $g_n=1$ on $e(K_n)$. The function $f=\sum_n2^{-n}g_n$ is continuous, since the series converges uniformly. It satisfies $f(p)=0$, and it is positive on $e(X)$.

So $x\mapsto1/f(e(x))$ is a continuous real function on $X$. It is bounded, because $X$ is pseudocompact. Hence there is $\varepsilon>0$ with $f\ge\varepsilon$ on $e(X)$. Since $e(X)$ is dense in $\beta X$, we get $f\ge\varepsilon$ on $\beta X$. This contradicts $f(p)=0$. $\blacksquare$

## Remarks

If $X$ is also [functionally Hausdorff](../properties/functionally-hausdorff.md), then $e$ is injective: a continuous function $f\colon X\to[0,1]$ with $f(x)\ne f(y)$ [extends to $\beta X$](stone-cech-evaluation-extension.md), that is, $f=\tilde f\circ e$ with $\tilde f$ continuous, so $e(x)\ne e(y)$. In this case $e$ is a continuous bijection from $X$ onto a compact Hausdorff space.
