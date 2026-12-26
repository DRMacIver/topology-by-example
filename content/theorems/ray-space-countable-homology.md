---
name: Countably many rays support each singular homology class
kind: general
concerns: {operators: [ray-resolution], properties: [countable, acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.RayResolution.countable_homology_support
---
## Statement

For a [ray space](../operators/ray-resolution.md) $R(X)$,
a commutative ring $A$ and $n\geq0$, every
[singular homology](../glossary/singular-homology.md) class
in $H_n(R(X);A)$ comes from $H_n(R(D);A)$ for some
[countable](../properties/countable.md) subspace $D\subseteq X$.
The map on homology is induced by inclusion of the rays.

## Proof

The image of every compact metrizable space in $R(X)$ is
compact and therefore [meets only countably many rays](ray-space-label-support.md).
The [support criterion](homology-range-support.md) gives a
subspace carrying the class whose labels form a countable
set $D$. The order on labels in $D$ is the induced order,
since singleton closures restrict by intersection. Thus
$R(D)$ [embeds in $R(X)$](ray-space-embedding.md) as the
union of the corresponding rays. The inclusion of the supporting
subspace factors through $R(D)$, giving the claim.
$\blacksquare$
