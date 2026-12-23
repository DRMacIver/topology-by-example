---
name: Separation in spaces with three layers
kind: general
concerns:
  properties: [t2, semiregular]
status: lean
lean: TopologyByExample.ThreeLayers.separation
---
## Statement

Let $L$, $A$ and $B$ be subsets of a space $Z$, and let $X=\Lambda_Z(L;A,B)$ be the [space with three layers](../glossary/three-layers.md).

1. If $Z$ is [Hausdorff](../properties/t2.md) and $L$ is disjoint from $A\cup B$, then $X$ is Hausdorff.
2. If $Z$ is [regular](../properties/regular.md) and $L\subseteq\overline A\cap\overline B$, then $X$ is [semiregular](../properties/semiregular.md).

## Proof

*1.* Two points with different images in $Z$ are separated by the preimages of two disjoint open sets. Two different points with the same image lie in different upper layers, which are disjoint open sets.

*2.* Let $W$ be a basic open set given by the open set $U\subseteq Z$, and let $x\in W$. As $Z$ is regular, there is an open set $V$ with $\pi(x)\in V\subseteq\overline V\subseteq U$. Let $O$ be the basic neighbourhood of $x$ of the same kind as in the neighbourhood base at $x$, given by $V$. The set $\pi^{-1}(\overline V)$ is closed and contains $O$, so $\operatorname{int}\overline O\subseteq\pi^{-1}(U)$. If $x$ is in the lower layer, then $W=\pi^{-1}(U)$ and we are done.

Let $x$ be in an upper layer, say $x=(z,0)$. Then $O=V_0$. The other upper layer is open and disjoint from $O$, so it is disjoint from $\overline O$. Suppose that a point $(y,\ell)$ belongs to $\operatorname{int}\overline O$. Since $y\in\overline B$, every neighbourhood of $(y,\ell)$ contains points of the form $(b,1)$, and these are not in $\overline O$. This is a contradiction. So $\operatorname{int}\overline O\subseteq U_0\subseteq W$. $\blacksquare$
