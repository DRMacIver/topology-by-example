---
name: Long line bundle with two points at infinity
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LongLineBundleTwoEnds
  module: TopologyByExample.Spaces.LongLineBundleEnds
forms:
  subject: the long line bundle with two points at infinity
---
## Definition

Let $L=\omega_1\times[0,1)$ be the [long ray](../long-ray/index.md). For $\alpha<\omega_1$ let $L_\alpha$ be the set of all $(\xi,t)\in L$ with $\xi<\alpha$. Let $w_\alpha:L\to(0,\infty)$ for $\alpha<\omega_1$ be functions such that all quotients $w_\beta/w_\alpha$ are continuous on $L_\alpha\cap L_\beta$, and such that for all $\alpha<\omega_1$ and $m\in\mathbb N$ there are only finitely many $\xi<\alpha$ with $w_\alpha(\xi,t)\le m$ for some $t$. [Such functions exist](../long-line-bundle-end/results/weights.md).

Let $E=L\times\mathbb R$ as a set. A set $U\subseteq E$ is open if for all $\alpha<\omega_1$ the set $\{(p,r)\in L_\alpha\times\mathbb R:(p,r/w_\alpha(p))\in U\}$ is open in the product $L_\alpha\times\mathbb R$. Then $(p,r)\mapsto(p,w_\alpha(p)r)$ is a homeomorphism of the open subset $L_\alpha\times\mathbb R$ of $E$ onto this product. Let $E^+$ and $E^-$ be the sets of all $(p,r)\in E$ with $r>0$ and with $r<0$.

The space $X$ consists of $E$ and two further points $+\infty$ and $-\infty$. The set $E$ is open in $X$ and has the topology just defined. The sets $\{+\infty\}\cup E^+\setminus K$ with $K\subseteq E$ compact form a neighbourhood base of $+\infty$, and the sets $\{-\infty\}\cup E^-\setminus K$ form one of $-\infty$. We call these sets the neighbourhoods of $+\infty$ and of $-\infty$ that belong to $K$.

## Description

The set $L\times\{0\}$ is a copy of the long ray. The closure of every neighbourhood of $+\infty$ and of every neighbourhood of $-\infty$ contains all of it outside a compact set. So the space, which is [Hausdorff](t2.md), is [not Urysohn](urysohn.md). It is [semiregular](semiregular.md), and it is [not strongly connected](strongly-connected.md).

The space is [sequentially compact](sequentially-compact.md) and a [Fréchet–Urysohn space](frechet-urysohn.md). It is not [first countable](../../theorems/first-countable-t2-countably-compact-implies-regular.md), since countably compact Hausdorff spaces with this property are regular. It is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md), and it is of the [second category](second-category.md). It does not satisfy the [countable chain condition](countable-chain-condition.md).
