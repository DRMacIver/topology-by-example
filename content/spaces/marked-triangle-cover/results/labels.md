---
name: All even labels occur at the marked sheet
order: 3
status: lean
lean: TopologyByExample.TriangleGroups.Marked.range_marked
---
## Statement

The restriction of $\lambda$ to $H$ is onto $A_{17}$.

## Proof

Use the [sheet permutations](../index.md) and put
$w=(ab^3ab^{-3})^2$. On the sheets the word $ab^3ab^{-3}$
sends $0$ to $37$ and $37$ to $1$, so $w$ sends $0$ to $1$.
On the seventeen labels the permutation
$\lambda(b)^3$ adds $5$ modulo $17$. It carries the support
$\{0,3,7,11\}$ of $\lambda(a)$ to the disjoint set
$\{5,8,12,16\}$. Thus $\lambda(w)=1$.

Consequently $u=waw^{-1}$ lies in $H$ and has label $\lambda(a)$.
Also $ab=c^{-1}\in H$. Hence the image contains both
$\lambda(a)$ and $\lambda(b)$, which
[generate $A_{17}$](../../../theorems/triangle-fibre-product-perfect.md).
$\blacksquare$
