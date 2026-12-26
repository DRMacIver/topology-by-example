---
name: Countably many additional rays detect equality in homology
kind: general
concerns: {operators: [ray-resolution], properties: [countable, acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.RayResolution.homology_equal_iff
---
## Statement

Let $S$ be any subspace of a [ray space](../operators/ray-resolution.md)
$R(X)$, let $A$ be a commutative ring and let $n\geq0$.
Two [singular homology](../glossary/singular-homology.md) classes
in $H_n(S;A)$ have equal images in $H_n(R(X);A)$ if and only if
they have equal images in $H_n(S\cup D;A)$ for some subset
$D\subseteq R(X)$ meeting only [countably](../properties/countable.md)
many rays. The maps are induced by inclusion.

## Proof

*From the full space.* Every continuous image of a compact
metrizable space in $R(X)$ is compact, hence
[meets at most countably many rays](ray-space-label-support.md).
The [criterion for homology relations](homology-range-equality.md)
therefore supplies such a set $D$.

*From the smaller space.* Apply the homomorphism induced by
$S\cup D\hookrightarrow R(X)$. $\blacksquare$
