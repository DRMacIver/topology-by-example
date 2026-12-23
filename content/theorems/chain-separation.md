---
name: Separation in chains along thick families
kind: general
concerns:
  properties: [regular, functionally-hausdorff, totally-disconnected, totally-separated]
status: lean
lean: TopologyByExample.JonesChain.separation
---
## Statement

Let $Z$ be a [completely regular](../properties/completely-regular.md) $T_1$ space, and let $C_A(Z)$ be a [chain](../glossary/chain-along-thick-family.md).

1. The space $C_A(Z)$ is a [regular](../properties/regular.md) $T_1$ space.
2. If there is at most one apex, then $C_A(Z)$ is [functionally Hausdorff](../properties/functionally-hausdorff.md).
3. If the [clopen](../glossary/clopen-set.md) sets form a base of $Z$, then $C_A(Z)$ is [totally disconnected](../properties/totally-disconnected.md). If there is also at most one apex, then $C_A(Z)$ is [totally separated](../properties/totally-separated.md).

## Proof

*The space is $T_1$.* A point of a copy is closed, because [the copies are closed](chain-closed-copies.md). An apex is closed, because the union of all copies and any other apices is open.

*Functions.* Let $Y$ be a space with points $a$ and $b$ such that for every $z\in Z$ and every neighbourhood $V$ of $z$ there is a continuous function $f\colon Z\to Y$ with $f(z)=a$ and with the value $b$ outside $V$. Let $x=\kappa_n(z)$ and let $W$ be a neighbourhood of $x$. We construct a continuous function $g\colon C_A(Z)\to Y$ with $g(x)=a$ and with the value $b$ outside $W$. For every $m$ for which there is $w\in Z$ with $\kappa_m(w)=x$, let $f_m\colon Z\to Y$ be continuous with $f_m(w)=a$ and with the value $b$ outside $\kappa_m^{-1}(W)$ and at all points of the thick family other than $w$. This is possible, since these points form a closed set. For all other $m$ let $f_m$ be constant with the value $b$. At a glued point other than $x$ both functions have the value $b$, and at $x$ all functions that are defined there have the value $a$. So there is a function $g$ with $g\circ\kappa_m=f_m$ for all $m$ and with the value $b$ at the apices. If $|m-n|\ge2$, then $f_m$ is constant with the value $b$. So $g$ is continuous.

*1.* Let $W$ be a neighbourhood of $x$. We show that $W$ contains a closed neighbourhood of $x$. If $x$ lies in a copy, let $g$ be the function above for $Y=[0,1]$, $a=0$ and $b=1$. The set $\{g\le\frac12\}$ is a closed neighbourhood of $x$ that is contained in $W$. Let $x=+\infty$. There is $c$ such that $\kappa_n^{-1}(W)\in\mathcal F$ for all $n>c$. For these $n$ choose $P_n\in\mathcal F$ with $\overline{P_n}\subseteq\kappa_n^{-1}(W)$. Let $S$ consist of $+\infty$ and the sets $\kappa_n(\overline{P_n})$ with $n>c$. Then $S\subseteq W$, and $S$ is a [neighbourhood](chain-neighbourhoods.md) of $+\infty$. For every $m$ the set $\kappa_m^{-1}(S)$ is the union of $\overline{P_m}$, or of the empty set if $m\le c$, and a set of points of the thick family. So it is closed. It is empty for $m<c$. Hence $S$ is closed. The argument for $-\infty$ is the same.

*2.* Of two different points of $C_A(Z)$ at least one lies in a copy. The function above for $Y=[0,1]$, with the complement of the other point as $W$, separates them.

*3.* Let $x$ be a point of a copy, and let $y\ne x$. The function above for the discrete space $Y=\{0,1\}$, with the complement of $\{y\}$ as $W$, shows that there is a clopen set that contains $x$ but not $y$. So a connected set that contains a point of a copy has no other point. A connected set of apices is a finite $T_1$ space, and so it has at most one point. Hence $C_A(Z)$ is totally disconnected. If there is at most one apex, then of any two different points at least one lies in a copy. So the space is totally separated. $\blacksquare$
