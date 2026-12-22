---
name: A two-point discrete kernel from a moving closed point
kind: implication
hypotheses: [artinian, connected, dim-at-most-one, abelian-homeomorphism-group, has-closed-point, ~has-isolated-point, ~homeomorphism-fixed-point-property]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.AbelianHomeomorphismGroup.kernel_moving
---
## Statement

Let $X$ be a [connected](../properties/connected.md)
[Artinian](../properties/artinian.md) space of
[dimension at most one](../properties/dim-at-most-one.md) with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Suppose $X$ has a [closed point](../properties/has-closed-point.md),
no [isolated point](../properties/has-isolated-point.md), and a
[fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md).
Then $X$ is a [D-space](../properties/van-douwen-d-space.md).

## Proof

Take a closed point $p$ and a homeomorphism $f$ with $q=f(p)\ne p$.
Write $U_x$ for the least open neighbourhood of $x$.
We show that $U_p\cup U_q=X$.

Let $x\in U_p$. The [transposition argument](artinian-abelian-cwh-no-isolated.md)
gives a point $z\in U_x\cap U_{f(x)}\subseteq U_p\cap U_q$.
Consider the cover
$$
U_p,\qquad U_q,\qquad X\setminus\{p,q\}.
$$
Take an open shrinking with no triple intersection. The first member must
still contain $p$, since $p$ belongs to neither of the other two.
It therefore contains $U_p$, and likewise the second contains $U_q$.
If $z\in U_y$, then $y$ must belong to $U_p\cup U_q$, for otherwise
the third member would contain $y$ and hence $z$.

It follows that every specialisation of $x$ belongs to $U_p\cup U_q$.
For $x\in U_q$ use $f^{-1}$ instead. Thus the complement of this
union contains $U_y$ for each of its points $y$. The union is
nonempty and clopen, so connectedness makes it all of $X$. The
closed discrete pair $\{p,q\}$ now works as a kernel for every open
neighbourhood assignment. $\blacksquare$
