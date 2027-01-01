---
name: "Cardinality and rank bounds for compact spaces failing the full transversal dichotomy"
kind: general
concerns:
  properties: [compact, t2, full-transversal-dichotomy, finite-cantor-bendixson-rank]
  spaces: [tagged-level-compactum]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.compact_bounds
---
## Statement

If a compact Hausdorff space $X$
[fails the full transversal dichotomy](../properties/full-transversal-dichotomy.md),
then
$$
\psi(X')\ge\mathfrak b,\qquad |X'|\ge\mathfrak b,\qquad
|X|\ge\mathfrak b,\qquad X''\ne\varnothing.
$$
Here $X'$ and $X''$ are the first two
[Cantor–Bendixson derivatives](../glossary/cantor-bendixson-derivative.md),
$\psi$ denotes [pseudocharacter](full-transversal-local-bounds.md)
and $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md).

## Proof

Use $X$ itself as a compact set through each point. Its only open
neighbourhood is $X$, so the [bounds for spaces of pointwise countable type](full-transversal-derived-bounds.md)
apply. $\blacksquare$

The [tagged level compactum](../spaces/tagged-level-compactum/index.md)
attains all three cardinal bounds and has a singleton second derivative,
as shown by the [derivative calculation](../spaces/tagged-level-compactum/results/derivatives.md)
and the [pseudocharacter calculation](../spaces/tagged-level-compactum/results/character.md).
