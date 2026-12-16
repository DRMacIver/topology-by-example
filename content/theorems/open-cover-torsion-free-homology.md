---
name: Torsion-free homology of an open union with vanishing positive homology on the overlap
kind: general
concerns:
  properties: [torsion-free-homology]
status: lean
lean: TopologyByExample.LocalOrderHomology.union
---
## Statement

Let $X=U\cup V$, with $U,V$ open and both having
[torsion-free integral homology](../properties/torsion-free-homology.md).
If $H_m(U\cap V;\mathbb Z)=0$ for every $m>0$, then $X$ also has
torsion-free integral homology.

## Proof

In degree zero integral homology is always free abelian on the path
components. For $n\ge 1$, the integral Mayer–Vietoris sequence gives
an exact sequence
$$
0\longrightarrow H_n(U)\oplus H_n(V)
\longrightarrow H_n(X)\longrightarrow H_{n-1}(U\cap V),
$$
since $H_n(U\cap V)=0$. The last group is zero or free abelian, so
any torsion element of $H_n(X)$ lies in the image of the preceding
injection. Its domain is torsion-free, hence the element is zero.
$\blacksquare$
