---
name: Finite generation of total homology for a union of two open sets
kind: general
concerns:
  properties: [finitely-generated-homology]
status: lean
lean: TopologyByExample.FiniteOpens.fgHomology_union
---
## Statement

Suppose $U,V$ are open in $X$ and $X=U\cup V$. If $U,V$ and $U\cap V$
all have [finitely generated total homology](../properties/finitely-generated-homology.md),
so does $X$.

## Proof

Use integral coefficients. For $n\ge1$ the Mayer–Vietoris sequence
is exact at the middle term of
$$
H_n(U)\oplus H_n(V)\longrightarrow H_n(X)\longrightarrow H_{n-1}(U\cap V).
$$
The kernel of the second map is a quotient of the first term and its
image is a subgroup of the last term. Both are finitely generated,
since subgroups of finitely generated abelian groups are finitely
generated. Lifts of generators of the image together with generators of
the kernel generate the middle term. In degree zero the first map is
surjective, which suffices. Finally, the middle term vanishes for all
sufficiently large $n$ because the outside terms do. $\blacksquare$
