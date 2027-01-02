---
name: Every motion has finite order
order: 2
status: lean
lean: TopologyByExample.PeriodicMotion.Space.motions_periodic
---
## Statement

For each motion $g$ there is an integer $n\ge 1$ with $g^n=1$.

## Proof

Projective motions form a subgroup of the affine ones, so let $g(x)=Lx+g(0)$ be
in $G$. Let $B$ be the finite set consisting of $g(0)$ and all displacements
$d_g(e_i)$. The coordinates of the vectors in $B$ generate a finite subfield $R$
of $K$. Let $W$ be the $R$-linear span of $B$, which is a finite set.

*The linear part maps $W$ into itself.* For $y\in B$ we have
$Ly=y+\sum_i y_i\,d_g(e_i)$, and the coefficients $y_i$ belong to $R$. Hence
$Ly\in W$, and $L$ is $R$-linear.

*Iteration.* Define maps $s_n:W\to W$ by $s_0=0$ and
$s_{n+1}(w)=w+L s_n(w)$. By induction on $n$,
$$
g^n(0)=s_n(g(0)),\qquad d_{g^n}(e_i)=s_n(d_g(e_i))\quad(i\in I).
$$
Indeed $g^{n+1}(0)=g(0)+Lg^n(0)$ and
$d_{g^{n+1}}(e_i)=L\bigl(e_i+d_{g^n}(e_i)\bigr)-e_i=d_g(e_i)+L\,d_{g^n}(e_i)$.

There are only finitely many maps $W\to W$, so $s_m=s_n$ for some $m<n$. An
affine map is determined by its value at $0$ and the displacements of the basis
vectors. Therefore $g^m=g^n$ and $g^{n-m}=1$. $\blacksquare$
