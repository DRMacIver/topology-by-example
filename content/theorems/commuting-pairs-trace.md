---
name: A trace criterion from two commuting pairs
kind: general
concerns:
  properties: [path-connected, rationally-acyclic, fixed-point-property]
status: lean
lean: TopologyByExample.PolygonCover.Criterion.rank_trace
---
## Statement

Let $X$ be path connected, with $\dim_{\mathbb Q}H_2(X;\mathbb Q)\le 2$.
In $\pi=\pi_1(X,x)$, with multiplication in order of traversal,
suppose there are elements $p_0,p_1,p_2$ such that $p_0$ commutes
with $p_1$ and $p_2$. Suppose there are a homomorphism
$s\colon\pi\to\mathbb F_2$ and three functions
$t_0,t_1,t_2\colon\pi\to\mathbb Z$ satisfying
$$
t_i(gh)=t_i(g)+(-1)^{s(g)}t_i(h).
$$

For every endomorphism $F$ of $\pi$ require $s(Fp_i)=0$
and require the matrix
$$
m_{ij}(F)=\tfrac12t_i(Fp_j),\qquad 0\le i,j\le 2,
$$
to be integral, with
$$
m_{00}(m_{11}+m_{22})-m_{01}m_{10}-m_{02}m_{20}
\equiv 0 \pmod 2.
$$
For the identity endomorphism require also $m\equiv I\pmod 2$.

Then $H_2(X;\mathbb Q)$ has dimension two, and the trace on it
of any continuous self-map of $X$ is different from $-1$.

## Proof

For $i=1,2$ put
$$
C_i(g,h)=\tfrac14t_0(g)(-1)^{s(g)}t_i(h).
$$
Expanding the two crossed homomorphism identities shows that
$C_i(g,h)+C_i(gh,k)=C_i(g,hk)+C_i(h,k)$.
Use the [pairing with commuting loops](group-two-cocycle-pairing.md)
to obtain functionals $E_i$ and classes $z_j=z(p_0,p_j)$ for
$j=1,2$. For a self-map $f$ inducing $F$ the evaluation matrix is
$$
B_{ij}=E_i(f_*z_j)=m_{00}m_{ij}-m_{0j}m_{i0}
\qquad(1\le i,j\le 2).
$$

For the identity map the evaluation matrix $A$ is congruent to $I$
modulo two. In particular its determinant is odd, so $z_1,z_2$
are linearly independent and hence a basis. In this basis $f_*$
has matrix $A^{-1}B$. Now
$\operatorname{tr}(\operatorname{adj}(A)B)\equiv\operatorname{tr}(B)
\equiv 0\pmod 2$, by the condition on $m(F)$. Dividing by $\det A$
cannot give $-1$. $\blacksquare$
