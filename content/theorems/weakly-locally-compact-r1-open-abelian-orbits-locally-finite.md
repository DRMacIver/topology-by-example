---
name: 'Local finiteness on weakly locally compact R₁ spaces with open orbits and commuting homeomorphisms'
kind: implication
hypotheses: [r1, weakly-locally-compact, abelian-homeomorphism-group, open-orbits]
conclusion: locally-finite
status: lean
lean: TopologyByExample.Alpha.Feathered.locally_finite
lean_proof: "@TopologyByExample.Alpha.Feathered.locally_finite X t h1 h2 h3 h4"
---
## Statement

Every [$R_1$](../properties/r1.md)
[weakly locally compact](../properties/weakly-locally-compact.md)
space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [open orbits](../properties/open-orbits.md) is
[locally finite](../properties/locally-finite.md).

## Proof

Each orbit $O$ is clopen, so it inherits weak local compactness
and $R_1$. It is homogeneous by restriction. Its homeomorphisms
extend by the identity off $O$ and therefore commute. Hence $O$ is
[uniquely homogeneous](homogeneous-abelian-homeo-implies-uniquely-homogeneous.md).

If $O$ fails $T_0$, it has
[fewer than three points](uniquely-homogeneous-not-t0-implies-not-at-least-three-points.md).
If it is disconnected, it is
[discrete](uniquely-homogeneous-not-connected-implies-discrete.md)
and therefore [finite](discrete-uniquely-homogeneous-implies-finite.md).
We may now suppose that $O$ is connected and $T_0$.

Then $O$ is [Hausdorff](r1-t0-implies-t2.md) and hence
[Čech complete](weakly-locally-compact-t2-implies-cech-complete.md).
It thus [admits a topological group structure](cech-complete-homogeneous-abelian-admits-group.md).
Inversion fixes the identity, so unique homogeneity makes it the
identity map. Hence $(xy)^{-1}=y^{-1}x^{-1}$ gives $xy=yx$ and
every element squares to the identity. The
[connected torsion group argument](connected-locally-compact-abelian-torsion.md)
shows $O$ is compact. By the
[compact homogeneous theorem](compact-t2-homogeneous-abelian-homeo-implies-finite.md)
it is finite.

In all cases the orbit is a finite open neighbourhood of each of
its points.
$\blacksquare$
