---
name: The square is countably compact
status: lean
lean: TopologyByExample.NovakSuffixLevels.countablyCompactSpace_square
order: 20
---
## Statement

The product $E\times E$ is [countably compact](../../../properties/countably-compact.md).

## Proof

Let $(x_n,y_n)$ be a sequence in $E\times E$, and let $a,b\in E$ be the limits that were chosen for $x=(x_n)$ and $y=(y_n)$ in the [definition](../index.md) of $E$. We show that $(a,b)$ is a cluster point.

A neighbourhood of $(a,b)$ contains $N(S,\lambda(a))\times N(T,\lambda(b))$ for some $S\in a$ and $T\in b$. There are infinitely many $n$ such that $S\in x_n$ and $T\in y_n$, such that $x_n=a$ if $a$ is a mark, and such that $y_n=b$ if $b$ is a mark. For these $n$ we have $x_n\in N(S,\lambda(a))$. If $a$ is a mark, then $x_n=a\in N(S,\lambda(a))$. If $a$ is not a mark, then $\lambda(a)$ is empty, and $S\in x_n$ suffices. In the same way $y_n\in N(T,\lambda(b))$. $\blacksquare$
