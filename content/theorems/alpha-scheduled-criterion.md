---
name: 'An exact criterion for simultaneous displays and local $\alpha$-properties'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Triple.UniversalOptimal.criterion
---
## Statement

Assume [universal optimal realisation](alpha-scheduled-realization.md).
Let $(B_i,H_i,T_i)_{i\in\mathbb N}$ be a sequence of triples
of families of subsets of $\mathbb N$. Let $P$ be any subset
of the ordered list
$$
 \alpha_1,\quad \alpha_{1.5},\quad \alpha_2,\quad \alpha_3,\quad \alpha_4 .
$$

We seek a space $X$ and a point $x\in X$ at which exactly the
properties in $P$ hold among these five. Require that $x$
[display](alpha-triple-tests.md) all the given triples on arrays
$(s_{i,n})_{n\in\mathbb N}$, with rows at different index pairs
$(i,n)$ disjoint. Such a space and point exist if and only if both
of the following hold.

1. $P$ is a final segment, possibly empty.
2. For each $i$, the families are [ideals](transversal-single-ideal.md)
   containing all finite sets, possibly full, with
   $B_i\subseteq H_i\subseteq T_i$. The triple passes every
   [test](alpha-triple-tests.md) for the properties in $P$.

## Proof

*The conditions give a common point.* The
[realisation with a prescribed final segment](alpha-scheduled-prescribe.md)
gives such a point and the required pairwise disjoint rows.

*A common point forces the conditions.* At a fixed point the
implications
[$\alpha_1\Rightarrow\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md),
[$\alpha_{1.5}\Rightarrow\alpha_2$](alpha-1-5-implies-alpha-2.md),
[$\alpha_2\Rightarrow\alpha_3$](alpha-2-implies-alpha-3.md)
and [$\alpha_3\Rightarrow\alpha_4$](alpha-3-implies-alpha-4.md)
all hold, since each argument uses only arrays at that point.
Thus $P$ is a final segment. Each array in turn displays its
triple there. The [ideal laws and necessary tests for a display](alpha-triple-tests.md)
give condition 2 for every $i$. $\blacksquare$
