---
name: Compact subsets of the bundle
status: lean
lean: TopologyByExample.Twist.compact_sets
order: 2
---
## Statement

Let $L$, the functions $w_\alpha$ and the space $E=L\times\mathbb R$ be as in the definition of the [long line bundle with one point at infinity](../index.md), or let $E$ be the space $H=L\times[-1,\infty)$ from the definition of the [bundle of half-lines with a one-sided point at infinity](../../long-line-bundle-one-sided-end/index.md). For a point $(p,r)$ let $|r|^*=|r|$ in the first case and $|r|^*=\max(r,0)$ in the second.

The space $E$ is locally compact and Hausdorff. For $\alpha<\omega_1$, $a\in L_\alpha$ and $n\in\mathbb R$ the set
$$B(\alpha,a,n)=\{(p,r)\in E:p\le a,\ w_\alpha(p)|r|^*\le n\}$$
is compact, and every compact subset of $E$ is contained in a set of this form.

## Proof

Let $F$ be $\mathbb R$ or $[-1,\infty)$. The long ray is locally compact and Hausdorff, and so are the products $L_\alpha\times F$. Any two points of $E$ are in one of the open sets $L_\alpha\times F$, which are homeomorphic to these products by the charts. So $E$ is locally compact and Hausdorff.

The chart with index $\alpha$ maps $(p,r)$ to a point $(p,s)$ with $|s|^*=w_\alpha(p)|r|^*$. So it maps $B(\alpha,a,n)$ onto the product of the closed interval of all $p\le a$ in the long ray and the set of all $s\in F$ with $|s|^*\le n$. Both factors are compact.

Let $K\subseteq E$ be compact. The projection $E\to L$ is continuous. So the image of $K$ has an upper bound $a$, and there is an $\alpha$ with $a\in L_\alpha$. The image of $K$ under the chart with index $\alpha$ is compact. Hence the function $(p,r)\mapsto w_\alpha(p)|r|^*$ is bounded on $K$ by some $n$, and $K\subseteq B(\alpha,a,n)$. $\blacksquare$
