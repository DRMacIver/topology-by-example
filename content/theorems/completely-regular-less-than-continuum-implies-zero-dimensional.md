---
name: Completely regular spaces smaller than the continuum are zero-dimensional
kind: implication
hypotheses: [completely-regular, cardinality-less-than-c]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.zeroDimensional_of_completelyRegular_small
---
## Statement

Every [completely regular](../properties/completely-regular.md) space $X$ of [cardinality less than the continuum](../properties/cardinality-less-than-c.md) is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Given a point $x$ and an open set $U$ containing it, choose a continuous function $f\colon X\to [0,1]$ with $f(x)=0$ and $f=1$ off $U$. Since $|f(X)|<\mathfrak c$, some $r\in(0,1)$ is missing from the image. Thus $\{f<r\}=\{f\le r\}$ is a clopen neighbourhood of $x$ contained in $U$. $\blacksquare$
