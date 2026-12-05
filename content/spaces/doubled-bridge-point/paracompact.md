---
value: true
status: lean
lean: instance
---
## Proof

Let $s_0,s_1:B\to X$ be the two sheet maps. Given an open cover $\mathcal V$ of $X$,
choose for each $b\in B$ a cover member $V_i(b)$ containing $s_i(b)$ for each
$i=0,1$. Then
$$
U_b=s_0^{-1}(V_0(b))\cap s_1^{-1}(V_1(b))
$$
is an open neighbourhood of $b$. Every point over $U_b$ lies in
$V_0(b)\cup V_1(b)$.

By [paracompactness of the bridge tree](../bridge-tree-point/paracompact.md),
the cover by the $U_b$ has a locally finite open refinement. Assign to each
member $W$ of this refinement an element $U_b$ containing it. Intersect
$\pi^{-1}(W)$ with each of the two cover members chosen for $b$.
These intersections cover $X$ and refine $\mathcal V$. They are locally
finite, because the inverse image of a neighbourhood meeting only finitely many
$W$ meets at most two intersections for each of those $W$. $\blacksquare$
