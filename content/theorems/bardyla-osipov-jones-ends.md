---
name: Agreement along the two gluing sets gives agreement at the ends of a Jones chain
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.apply_neg_eq_apply_pos
concerns:
  properties: [t1]
references:
  - {source: bardyla-osipov-2020, locator: "Proof of Theorem 3", note: "With the tail filters on the two edges of a deleted plank."}
---
## Statement

Let $H,K$ be disjoint closed subsets of a space $Y$. Let $\mathcal F_H$ and $\mathcal F_K$ be proper [filters](../glossary/filter-and-ultrafilter.md) on $Y$ with $H\in\mathcal F_H$ and $K\in\mathcal F_K$, and let $R$ be [T₁](../properties/t1.md). Suppose every continuous $f:Y\to R$ has a value $r$ for which
$$
 f^{-1}(\{r\})\in\mathcal F_H\cap\mathcal F_K.
$$
Then every continuous $g:J(Y,H,K)\to R$ on the [Jones chain](../glossary/jones-chain.md) satisfies $g(-\infty)=g(+\infty)$.

## Proof

For each $n\in\mathbb Z$ apply the hypothesis to $f_n(y)=g([n,y])$, obtaining $r_n$. If $n$ is even, the sets $H$, $f_n^{-1}(\{r_n\})$ and $f_{n+1}^{-1}(\{r_{n+1}\})$ belong to the proper filter $\mathcal F_H$, so they have a common point $y$. The identification $[n,y]=[n+1,y]$ gives $r_n=r_{n+1}$. If $n$ is odd, the intersection of $K$ and the two fibres belongs to $\mathcal F_K$ and gives the same equality, since these levels are glued along $K$.

All $r_n$ therefore have one common value $r$. Its fibre under $g$ meets every level. Every neighbourhood of either end contains entire levels, so both ends lie in the closure of the fibre. The fibre is closed since $R$ is T₁, giving the result. $\blacksquare$
