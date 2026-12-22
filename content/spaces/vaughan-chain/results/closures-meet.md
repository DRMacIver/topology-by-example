---
name: Open sets that contain the two glued sets have closures that meet
status: lean
lean: TopologyByExample.VaughanChain.entangled
order: 10
---
## Statement

Let $U$ and $W$ be open sets of Vaughan's space $V$ with $H\subseteq U$ and $K\subseteq W$. Then $\overline U\cap\overline W\ne\emptyset$.

## Proof

By the result on [open sets that contain $H$ or $K$](../../vaughan-space/results/open-sets-contain-columns.md), there are heights $m_1$ and $m_2$ such that $U$ contains all $(\alpha,i)$ with $i\ge m_1$ for uncountably many $\alpha$, and $W$ contains all $(\alpha,i)$ with $i\ge m_2$ for uncountably many $\alpha$. Let $m=\max(m_1,m_2)$. Both sets of ordinals are unbounded in $\omega_1$. By the result on [interleaving unbounded sets of countable ordinals](../../omega-one/results/interleaving-unbounded-sets.md) there is a countable limit ordinal $\mu$ such that for every $\beta<\mu$ there are $\alpha,\alpha'\in(\beta,\mu)$ with $(\alpha,m)\in U$ and $(\alpha',m)\in W$. The sets $\{(\delta,m):\beta<\delta\le\mu\}$ with $\beta<\mu$ form a neighbourhood base at $(\mu,m)$. So $(\mu,m)\in\overline U\cap\overline W$. $\blacksquare$
