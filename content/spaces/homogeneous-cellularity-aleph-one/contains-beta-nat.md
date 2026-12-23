---
value: true
status: lean
lean: TopologyByExample.HomogeneousCellularity.containsBetaNat
---
Fix a value $i\in\kappa$. For $c\in\lambda$ let $r_c$ be the row of level $0$ with identically true gating formulas and copy index $c$. These rows are distinct. For $b\in\{0,1\}^\lambda$ let $x_b(r_c)=i$ if $b(c)=1$, let $x_b(r_c)=\text{blank}$ if $b(c)=0$, and let $x_b(r)=\text{blank}$ for all other rows $r$. The only non-blank values are taken at the rows $r_c$, whose gating formulas are true. So $x_b\in X$. The map $b\mapsto x_b$ is continuous and injective on the compact space $\{0,1\}^\lambda$, and $X$ is [Hausdorff](t2.md). So it is an embedding.

Since $\lambda=2^{\aleph_1}\ge\mathfrak c$, the cube $\{0,1\}^\lambda$ contains a copy of $\{0,1\}^{\mathfrak c}$: extend each point by $0$ on the remaining coordinates. The cube $\{0,1\}^{\mathfrak c}$ [contains a copy of $\beta\mathbb N$](../cantor-cube-continuum/contains-beta-nat.md). $\blacksquare$
