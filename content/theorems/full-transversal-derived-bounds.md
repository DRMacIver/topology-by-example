---
name: "The first two derivatives when the full transversal dichotomy fails"
kind: general
concerns:
  properties: [t2, pointwise-countable-type, full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.derived_bounds_of_failure
---
## Statement

Let $X$ be a Hausdorff space of
[pointwise countable type](../properties/pointwise-countable-type.md)
that [fails the full transversal dichotomy](../properties/full-transversal-dichotomy.md).
Then
$$
\psi(X')\ge\mathfrak b,\qquad |X'|\ge\mathfrak b,\qquad
|X|\ge\mathfrak b,\qquad X''\ne\varnothing.
$$
Here $X'$ and $X''$ are the first two
[Cantor–Bendixson derivatives](../glossary/cantor-bendixson-derivative.md),
$\psi$ denotes [pseudocharacter](full-transversal-local-bounds.md)
and $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md).

## Proof

Choose a point $x$ of failure. By pointwise countable type there
is a compact set $K$ through $x$ with a countable outer base. Use
$U=X$ in the [local lower bounds](full-transversal-local-bounds.md).
They give $\psi(K\cap X')\ge\mathfrak b$ and $|K\cap X'|\ge\mathfrak b$.

A family of open sets in $X'$ singling out a point of $K\cap X'$
still singles it out after restriction. Thus
$\psi(K\cap X')\le\psi(X')$. The cardinality bounds follow from
$K\cap X'\subseteq X'\subseteq X$. Finally
[$x\in X''$](full-transversal-second-derivative.md). $\blacksquare$
