---
name: Bihomogeneous spaces with an abelian homeomorphism group have a torsion homeomorphism
  group
kind: implication
hypotheses:
- bihomogeneous
- abelian-homeomorphism-group
conclusion: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.bihomogeneous_abelian_torsion
---
## Statement

Every [bihomogeneous](../properties/bihomogeneous.md) space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).

## Proof

Given $f \in \operatorname{Homeo}(X)$ and a point $x \in X$, bihomogeneity gives $g$ swapping $x$ and $f(x)$. Since $\operatorname{Homeo}(X)$ is abelian and acts transitively, the unique autohomeomorphism carrying $x$ to $f(x)$ must satisfy $f = g$, and thus $f^2(x) = g(f(x)) = x$; by uniqueness $f^2 = \operatorname{id}$. $\blacksquare$
