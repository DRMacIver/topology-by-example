---
name: An abelian covering group detects torsion at first Betti number one
kind: general
concerns:
  properties: [compact, cw-complex, path-connected, torsion-free-homology, trivial-first-homology]
status: lean
lean: TopologyByExample.CWComplexes.firstHomology_torsion_of_cover
---
## Statement

Let $X$ be a path-connected [compact](../properties/compact.md)
[CW complex](../properties/cw-complex.md) with first rational
Betti number one. Suppose $p:E\to X$ is a covering with
$E$ nonempty and path connected and a noncyclic abelian group $G$ of covering
transformations acts freely and transitively on each fibre.
Then $H_1(X;\mathbb Z)$ has a nonzero element of finite order.

## Proof

Fix $e\in E$. Lift each loop based at $p(e)$ starting at $e$ and
record the unique $g\in G$ taking $e$ to its endpoint. This gives a
homomorphism $\pi_1(X,p(e))\to G$, since $G$ is abelian. It is
surjective, as a path from $e$ to $ge$ projects to such a loop.
By the degree-one Hurewicz theorem this homomorphism factors through
$H_1(X;\mathbb Z)$.

The first homology group is [finitely generated](cw-compact-implies-finitely-generated-homology.md)
and has [rank one](rational-integral-homology-rank.md). If it
were torsion-free it would be infinite cyclic, forcing its quotient
$G$ to be cyclic as well. $\blacksquare$
