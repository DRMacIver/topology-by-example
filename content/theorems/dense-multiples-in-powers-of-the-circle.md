---
name: Dense multiples in powers of the circle
kind: general
status: lean
lean: TopologyByExample.PowerSubspace.dense_nsmul
concerns:
  properties: [separable]
---
## Statement

Let $\mathbb T=\mathbb R/\mathbb Z$, let $\kappa$ be a set, and let $z\in\mathbb T^\kappa$ be a
point whose coordinates $z_k$, $k\in\kappa$, are linearly independent over $\mathbb Z$. Then the
multiples $nz$ with $n\in\mathbb N$ are dense in $\mathbb T^\kappa$.

## Proof

A nonempty open set of $\mathbb T^\kappa$ contains a nonempty open set that restricts only
finitely many coordinates. So we may assume that $\kappa$ is finite.

Let $H$ be the closure of $\{nz:n\in\mathbb N\}$ in the compact group $\mathbb T^\kappa$. It is closed
under addition. It also contains $-z$. Indeed the sequence $(nz)$ has a cluster point, so for each
neighbourhood $U$ of $0$ there are $m\ge 1$ and $n\geq m+1$ with $(n-m)z\in U$, and then
$(n-m-1)z\in -z+U$. So $H$ is a closed subgroup. If
$H\ne\mathbb T^\kappa$, then some nontrivial character of the compact group $\mathbb T^\kappa/H$ gives a
nontrivial character of $\mathbb T^\kappa$ that vanishes on $H$. It has the form
$x\mapsto\sum_k m_kx_k$ with integers $m_k$, not all $0$. So $\sum_k m_kz_k=0$, contrary to
linear independence. $\blacksquare$
