---
name: Detecting homology relations in Alexandrov T₀ spaces
kind: general
concerns: {properties: [alexandrov, t0, countable, acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.homology_equal_iff_of_alexandrov
---
## Statement

Let $S$ be a subspace of an [Alexandrov](../properties/alexandrov.md)
[$T_0$](../properties/t0.md) space $X$, let $R$ be a
commutative ring and let $n\geq0$. Two
[singular homology](../glossary/singular-homology.md) classes
in $H_n(S;R)$ have equal images in $H_n(X;R)$ if and only if
they have equal images in $H_n(S\cup D;R)$ for some
[countable](../properties/countable.md) set $D\subseteq X$.
All maps are induced by inclusions.

## Proof

*From equality in $X$.* The [lifting property](ray-space-lifting.md)
of the ray projection implies that every continuous map from a
compact metrizable space into $X$ has
[countable image](ray-space-lifting-countable-range.md).
The [criterion for homology relations](homology-range-equality.md)
gives the required countable set.

*From equality in $S\cup D$.* Apply the homomorphism induced by
$S\cup D\hookrightarrow X$. $\blacksquare$
