---
name: Compactness from the two inward fibres
order: 3
status: lean
lean: TopologyByExample.UltrafilterIntervals.compact_segment
---
## Statement

For $a<b$ the segment $K(a,b)$ is compact.

## Proof

Let $\mathcal F$ be an [ultrafilter](../../../glossary/filter-and-ultrafilter.md)
on $Y$ containing $K(a,b)$. Its projection has a limit $x\in[a,b]$ by
compactness of the closed interval.

*Concentration over $x$.* If $\pi^{-1}(\{x\})\in\mathcal F$, then
$\mathcal F$ contains the singleton ordinary point or one of the two
fibres. Whichever it contains lies entirely in $K(a,b)$. Each fibre is
[a copy of $\mathbb{N}^*$](fibres.md), hence
[compact](../../../spaces/stone-cech-remainder/compact.md). This gives a
limit in $K(a,b)$.

*Interior limit.* Otherwise $\mathcal F$ contains the complement of
$\pi^{-1}(\{x\})$. If $a<x<b$, then $\mathcal F$ converges to the ordinary
$x$. Indeed, every $O(x;c,d)$ contains all points projecting into
$(c,d)\setminus\{x\}$.

*Endpoint limit.* Suppose $x=a$ or $x=b$, and let $s$ be the inward sign.
On a member of $\mathcal F$ the coordinate lies strictly on that side of
$x$ at distance $t$ with $0<t<r_0$. Choose for each such point $y$ an
index $n(y)$ with
$$
r_{n(y)+2}<t<r_{n(y)}.
$$
For instance, subtract one from the least $k$ with $r_k\leq t$.
Thus $y\in B_{n(y)}^s(x)$. Set $n(y)=0$ elsewhere.

The image ultrafilter $p$ under $y\mapsto n(y)$ is free.
If $p$ were principal at $n$, the distance would be at least $r_{n+2}>0$
on a member of $\mathcal F$, contradicting convergence to $x$.
For every $A\in p$, the points with $n(y)\in A$ form a member of
$\mathcal F$, so $W(x,s,A)\in\mathcal F$. Hence $\mathcal F$ converges
to $(x,s,p)\in K(a,b)$. This supplies a limit in the segment in every case. $\blacksquare$
