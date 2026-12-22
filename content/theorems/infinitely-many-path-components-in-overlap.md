---
name: Infinitely many path components in an overlap obstruct finite generation of first homology
kind: general
concerns:
  properties: [path-connected, finitely-generated-homology, trivial-first-homology]
status: lean
lean: TopologyByExample.not_moduleFinite_firstHomology_of_infinite_inter
---
## Statement

Let $X=U\cup V$, where $U$ and $V$ are [path connected](../properties/path-connected.md)
open sets and $U\cap V$ has infinitely many path components. Then
$H_1(X;R)$ is not finitely generated over any nonzero commutative
Noetherian ring $R$.

## Proof

With coefficients in $R$, the Mayer–Vietoris sequence is exact at the
middle term of
$$
H_1(X)\longrightarrow H_0(U\cap V)
\xrightarrow{f} H_0(U)\oplus H_0(V).
$$
The target of $f$ is isomorphic to $R^2$, so its submodule
$\operatorname{im} f$ is finitely generated. If $H_1(X)$ were finitely
generated, its image $\ker f$ would be too. Lifting generators for
$\operatorname{im} f$ and adjoining generators for $\ker f$ would
give finitely many generators for $H_0(U\cap V)$. But this module
is free on the infinitely many path components of $U\cap V$.
$\blacksquare$
