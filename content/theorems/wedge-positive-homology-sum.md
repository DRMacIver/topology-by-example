---
name: Positive homology of a wedge
kind: general
concerns:
  operators: [wedge]
  properties: [trivial-first-homology, torsion-free-homology, acyclic]
status: lean
lean: TopologyByExample.WedgeAt.bijective_positiveHomologySum
---
## Statement

Let $X$ and $Y$ be [T₁ spaces](../properties/t1.md) and identify
$x\in X$ with $y\in Y$ to form $X\vee Y$. Assume $x$ has an open
neighbourhood $A$ contracting to $x$ with $x$ fixed and $y$ has such
a neighbourhood $B$ contracting to $y$ with $y$ fixed.
For every commutative ring $R$ and every $n>0$, the inclusions $i,j$
give an isomorphism
$$
\begin{aligned}
H_n(X;R)\oplus H_n(Y;R)&\longrightarrow H_n(X\vee Y;R),\\
(a,b)&\longmapsto i_*a+j_*b .
\end{aligned}
$$

## Proof

Use the open cover $U=X\vee B$, $V=A\vee Y$. Pasting the contractions
on the two closed pieces of $A\vee B$ contracts $U\cap V$.
In the Mayer–Vietoris sequence
$$
H_n(U\cap V)\to H_n(U)\oplus H_n(V)\to H_n(X\vee Y)
\to H_{n-1}(U\cap V)\to H_{n-1}(U)\oplus H_{n-1}(V)
$$
with coefficients in $R$, the first group vanishes. The last map is
injective. For $n>1$ its domain is zero, and for $n=1$ the augmentation
on the first component recovers the coefficient of the class of the
joining point. Thus the middle sum map is bijective. The contractions
extend by the identity to deformation retractions of $U$ onto $X$ and
$V$ onto $Y$, giving the stated isomorphism. $\blacksquare$
