---
name: Compact transitive actions on aspherical CW-complexes
kind: general
concerns:
  properties: [compact, connected, cw-complex, homogeneous, aspherical, abelian-fundamental-group]
status: lean
lean: TopologyByExample.CWComplexes.torus_of_compact_transitive
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md)
[aspherical](../properties/aspherical.md)
[CW-complex](../properties/cw-complex.md). If a compact Hausdorff
group acts continuously and transitively on $X$, then $X$ is
homeomorphic to $(S^1)^n$ for some $n\ge 0$.

## Proof

Fix a point of $X$ and let $\Gamma$ be its fundamental group. The centre
$Z$ of $\Gamma$ has [finite index](cw-compact-transitive-centre.md),
say $m$. We show that $g\mapsto g^m$ is a homomorphism into $Z$.

Choose representatives $t_C$ of the cosets $C\in Z\backslash\Gamma$.
For $g\in\Gamma$ write
$$
t_Cg=z(C,g)t_{Cg},\qquad z(C,g)\in Z.
$$
Since $z(C,gh)=z(C,g)z(Cg,h)$ and $g$ permutes the cosets, the product
$\prod_C z(C,g)$ defines a homomorphism to $Z$. On each cycle of
length $r$ of right multiplication by $g$, the product is
$t_Cg^rt_C^{-1}=g^r$, since $g^r\in Z$. Thus the full product is $g^m$.

The group $\Gamma$ is
[torsion-free](cw-compact-connected-aspherical-implies-torsion-free-pi1.md).
Hence this homomorphism has trivial kernel, so $\Gamma$ is abelian.
The same holds at every point. It follows that $X$ has the
[homotopy type of a finite torus](cw-abelian-aspherical-torus.md).

Every element of the acting group gives a homeomorphism of $X$, so $X$
is homogeneous. It is consequently a
[manifold without boundary](cw-compact-homogeneous-implies-manifold.md).
The [rigidity theorem for a transitive compact group](torus-rigidity-compact-action.md)
now gives a homeomorphism with the torus. $\blacksquare$
