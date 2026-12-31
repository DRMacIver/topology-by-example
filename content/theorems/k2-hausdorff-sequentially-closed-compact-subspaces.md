---
name: 'Sequential closedness of compact Hausdorff subspaces under the $k_2$-Hausdorff condition'
kind: general
concerns:
  properties: [k2-hausdorff, compact, t2, sequential]
status: lean
lean: TopologyByExample.CompactSequence.seqClosed
---
## Statement

Every [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) subspace $K$ of a
[$k_2$-Hausdorff](../properties/k2-hausdorff.md) space $X$ is
sequentially closed in $X$.

## Proof

Suppose $x_n\in K$ and $x_n\to x$ in $X$. Map the compact convergent
sequence $L=\mathbb N\cup\{\infty\}$ continuously to $X$ by
$f(n)=x_n$ and $f(\infty)=x$. On the compact Hausdorff space
$L\times K$ compare the maps $(s,y)\mapsto f(s)$ and $(s,y)\mapsto y$.
The coincidence set is closed, so its projection to $L$ is compact
and hence closed. This projection is $f^{-1}(K)$ and contains every
natural number, so it contains $\infty$. Thus $x\in K$. $\blacksquare$
