---
name: Long line bundle with one point at infinity
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LongLineBundleEnd
  module: TopologyByExample.Spaces.LongLineBundleEnds
forms:
  subject: the long line bundle with one point at infinity
---
## Definition

Let $L=\omega_1\times[0,1)$ be the [long ray](../long-ray/index.md). For $\alpha<\omega_1$ let $L_\alpha$ be the set of all $(\xi,t)\in L$ with $\xi<\alpha$. [There are functions](results/weights.md) $w_\alpha:L\to(0,\infty)$ for $\alpha<\omega_1$ with the following two properties, and we fix them.

- For all $\alpha,\beta<\omega_1$ the quotient $w_\beta/w_\alpha$ is continuous on $L_\alpha\cap L_\beta$.
- For all $\alpha<\omega_1$ and $m\in\mathbb N$ there are only finitely many $\xi<\alpha$ such that $w_\alpha(\xi,t)\le m$ for some $t\in[0,1)$.

Let $E=L\times\mathbb R$ as a set. A set $U\subseteq E$ is open if for all $\alpha<\omega_1$ the set $\{(p,r)\in L_\alpha\times\mathbb R:(p,r/w_\alpha(p))\in U\}$ is open in the product $L_\alpha\times\mathbb R$. By the first property $(p,r)\mapsto(p,w_\alpha(p)r)$ is a homeomorphism of the open subset $L_\alpha\times\mathbb R$ of $E$ onto the product $L_\alpha\times\mathbb R$. We call it the chart with index $\alpha$. So $E$ is locally a product of $L$ and a line, but the scale on the line changes from chart to chart.

The space $X$ consists of $E$ and one further point $\infty$. The set $E$ is open in $X$ and has the topology just defined. The sets
$$\{\infty\}\cup\{(p,r)\in E:r\ne0\}\setminus K$$
with $K\subseteq E$ compact form a neighbourhood base of $\infty$. We call such a set the neighbourhood that belongs to $K$.

## Description

Every line $\{p\}\times\mathbb R$ converges at both ends to the point $\infty$. The set $L\times\{0\}$ is a copy of the long ray. The neighbourhoods of $\infty$ in this base are disjoint from it, although each of their closures contains all of it outside a compact set. For this reason the space is neither [regular](../../theorems/regular-implies-semiregular.md) nor [semiregular](semiregular.md). It is [functionally Hausdorff](functionally-hausdorff.md).

The space is [sequentially compact](sequentially-compact.md) and a [Fréchet–Urysohn space](frechet-urysohn.md). It is not [first countable](../../theorems/first-countable-t2-countably-compact-implies-regular.md), since countably compact Hausdorff spaces with this property are regular. It is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md), and it is of the [second category](second-category.md). It does not satisfy the [countable chain condition](countable-chain-condition.md).
