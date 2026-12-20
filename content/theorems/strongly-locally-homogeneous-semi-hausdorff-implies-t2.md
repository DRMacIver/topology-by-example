---
name: Semi-Hausdorff separation implies Hausdorff separation under strong local homogeneity
kind: implication
hypotheses: [strongly-locally-homogeneous, semi-hausdorff]
conclusion: t2
status: lean
lean: TopologyByExample.StrongLocalSeparation.t2_of_semiHausdorff
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[semi-Hausdorff](../properties/semi-hausdorff.md) space is
[Hausdorff](../properties/t2.md).

## Proof

Suppose distinct points $x,y$ have no disjoint neighbourhoods.
Semi-Hausdorff separation implies [T₁](semi-hausdorff-implies-t1.md),
so the space is R₀ and the points are distinguishable. They therefore
lie in a [clopen hyperconnected component](strong-local-separation-component.md)
$C$.

Choose a regular open set $U$ containing $x$ and omitting $y$.
Every open neighbourhood of any point of $C$ meets $U$ inside $C$
by hyperconnectedness. Thus $C\subseteq\overline U$. Since $C$ is open,
$$
y\in C\subseteq\operatorname{int}\overline U=U,
$$
a contradiction. $\blacksquare$
