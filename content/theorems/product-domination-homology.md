---
name: Homology when a space dominates a product with itself as a factor
kind: general
concerns:
  properties: [finitely-generated-homology, acyclic, rationally-acyclic, trivial-first-homology]
status: lean
lean: TopologyByExample.ProductDomination.positive
---
## Statement

Suppose $X$ and $Y$ are nonempty and there are maps
$i:X\times Y\to X$ and $r:X\to X\times Y$ with $ri$ homotopic to
the identity. For any commutative ring $R$ and any $n>0$,
$$
H_n(X;R)\text{ finitely generated}\quad\Longrightarrow\quad H_n(Y;R)=0.
$$

## Proof

Write $r=(p,q)$ and fix $x_0\in X$, $y_0\in Y$. Let
$u(x)=i(x,y_0)$ and $v(y)=i(x_0,y)$. On homology we have
$p_*u_*=1$ and $q_*v_*=1$, while $p_*v_*=0$ since $pv$ is
homotopic to a constant and $n>0$.

A surjective endomorphism of a finitely generated module over a
commutative ring is injective. To see this for $p_*$, express each
of a finite set of generators as a linear combination of their
images under $p_*$. The resulting matrix $A$ gives
$(I-Ap_*)m=0$ for the column $m$ of generators. Multiplying by
the adjugate shows that a polynomial in $p_*$ with constant
coefficient one annihilates the whole module. On the kernel
of $p_*$ this polynomial acts as the identity.

Thus $p_*v_*=0$ forces $v_*=0$. Since $q_*v_*=1$, the group
$H_n(Y;R)$ vanishes. $\blacksquare$
