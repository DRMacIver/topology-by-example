---
name: Every homogeneous space with an abelian homeomorphism group is uniquely homogeneous
kind: implication
hypotheses: [homogeneous, abelian-homeomorphism-group]
conclusion: uniquely-homogeneous
status: lean
lean: TopologyByExample.SampleTrivialResolutions.uniquelyHomogeneous_of_homogeneous_abelianHomeo
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) is [uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

Let $x, y \in X$, and suppose $g, h \in \mathrm{Homeo}(X)$ both satisfy $g(x) = h(x) = y$. For any $z \in X$, homogeneity gives $k \in \mathrm{Homeo}(X)$ with $k(x) = z$. Because $\mathrm{Homeo}(X)$ is abelian, $g(z) = g(k(x)) = k(g(x)) = k(h(x)) = h(k(x)) = h(z)$, so $g = h$. $\blacksquare$
