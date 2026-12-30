---
name: Homology vanishing on a well-ordered open cover
kind: general
concerns: {properties: [acyclic, rationally-acyclic, trivial-first-homology, compact]}
status: lean
lean: TopologyByExample.ChartLoops.vanish_cover
---
## Statement

Let $(U_i)_{i\in I}$ be a well-ordered open cover of $X$, let
$R$ be a commutative ring, and let $n\ge 0$. Suppose that for every
$i\in I$,
$$
H_{n+1}(U_i;R)=0,\qquad
H_n\left(U_i\cap\bigcup_{j<i}U_j;R\right)=0.
$$
Then $H_{n+1}(X;R)=0$.

## Proof

For an increasing union of open subspaces on which homology vanishes
in a given positive degree, it vanishes in the union as well. Indeed
every class has [compact support](compact-support-singular-homology.md),
and finitely many members of the chain cover that support. Their
largest member contains it. The empty union has trivial homology.

Now prove the conclusion on $\bigcup_{j\le i}U_j$ by transfinite
induction. The preceding observation gives vanishing on
$V_i=\bigcup_{j<i}U_j$, the increasing union of earlier initial
segments. In the Mayer–Vietoris exact sequence
$$
H_{n+1}(U_i;R)\oplus H_{n+1}(V_i;R)
\longrightarrow H_{n+1}(U_i\cup V_i;R)
\longrightarrow H_n(U_i\cap V_i;R)
$$
both outer groups vanish. This proves the induction step. Applying
the increasing union argument once more gives the result on $X$. $\blacksquare$
