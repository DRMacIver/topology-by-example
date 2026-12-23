---
name: Bundle of half-lines with a one-sided point at infinity
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LongLineBundleOneSidedEnd
  module: TopologyByExample.Spaces.LongLineBundleEnds
forms:
  subject: the bundle of half-lines with a one-sided point at infinity
---
## Definition

Let $L=\omega_1\times[0,1)$ be the [long ray](../long-ray/index.md). For $\alpha<\omega_1$ let $L_\alpha$ be the set of all $(\xi,t)\in L$ with $\xi<\alpha$. Let $w_\alpha:L\to(0,\infty)$ for $\alpha<\omega_1$ be functions such that all quotients $w_\beta/w_\alpha$ are continuous on $L_\alpha\cap L_\beta$, and such that for all $\alpha<\omega_1$ and $m\in\mathbb N$ there are only finitely many $\xi<\alpha$ with $w_\alpha(\xi,t)\le m$ for some $t$. [Such functions exist](../long-line-bundle-end/results/weights.md).

For $\lambda>0$ and $r\in[-1,\infty)$ let $\lambda\cdot r=\lambda r$ if $r\ge0$, and $\lambda\cdot r=r$ if $r<0$. Let $H=L\times[-1,\infty)$ as a set. A set $U\subseteq H$ is open if for all $\alpha<\omega_1$ the set of all $(p,r)\in L_\alpha\times[-1,\infty)$ with $(p,w_\alpha(p)^{-1}\cdot r)\in U$ is open in the product $L_\alpha\times[-1,\infty)$. Then $(p,r)\mapsto(p,w_\alpha(p)\cdot r)$ is a homeomorphism of the open subset $L_\alpha\times[-1,\infty)$ of $H$ onto this product. Let $H^+$ be the set of all $(p,r)\in H$ with $r>0$.

The space $X$ consists of $H$ and one further point $\infty$. The set $H$ is open in $X$ and has the topology just defined. The sets $\{\infty\}\cup H^+\setminus K$ with $K\subseteq H$ compact form a neighbourhood base of $\infty$. We call such a set the neighbourhood that belongs to $K$.

## Description

The set $L\times\{0\}$ is a copy of the long ray. The neighbourhoods of $\infty$ in this base are disjoint from it, although each of their closures contains all of it outside a compact set. So the space is [not regular](regular.md). The points of $L\times\{0\}$ are also limits of points $(p,r)$ with $r<0$. So they are not in the interiors of these closures, and the space is [semiregular](semiregular.md). It is [functionally Hausdorff](functionally-hausdorff.md).

The space is [sequentially compact](sequentially-compact.md) and a [Fréchet–Urysohn space](frechet-urysohn.md). It is not [first countable](../../theorems/first-countable-t2-countably-compact-implies-regular.md), since countably compact Hausdorff spaces with this property are regular. It is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md), and it is of the [second category](second-category.md). It does not satisfy the [countable chain condition](countable-chain-condition.md).
