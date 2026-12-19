---
value: false
status: lean
lean: TopologyByExample.ErdosNormExtension.not_homogeneousSpace
---

Let $z$ be a point of $Y$ other than $p$ and $g(0)$, and let $w \ne z$. The first
components of $z$ and $w$ in $\mathbb R^{\mathbb N} \times \mathbb R$ are
different sequences: two distinct points of $Y$ with the same sequence are $p$
and $g(0)$, because $g$ is injective and $p$ shares its sequence only with
$g(0)$. These sequences have their entries in the countable, hence
zero-dimensional, set $C$, so a clopen subset of $C^{\mathbb N}$ contains one and
not the other, and its preimage in $Y$ separates $z$ from $w$.

On the other hand, [no clopen set separates $p$ from $g(0)$](totally-separated.md).
So $\{p, g(0)\}$ is the only pair of distinct points of $Y$ that clopen sets do
not separate, and every self-homeomorphism of $Y$ maps it onto itself. In
particular no self-homeomorphism maps $p$ to $g(e_0)$, where $e_0$ is the first
unit vector. $\blacksquare$
