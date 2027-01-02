---
name: "Local sharpness of the bounds for failure of the full transversal dichotomy"
kind: general
concerns:
  properties: [compact, t2, full-transversal-dichotomy, finite-cantor-bendixson-rank]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.CompactWitness.exact_at_failure
---
## Statement

Let $X$ satisfy [conditions $(\ast_{\mathfrak b})$](full-transversal-compact-sharp.md),
where $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md).
If the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
fails at $x$, then every open neighbourhood $U$ of $x$ satisfies
$$
\psi(U\cap X')=|U\cap X'|=\mathfrak b,
$$
where $X'$ is the [first derivative](../glossary/cantor-bendixson-derivative.md)
and $\psi$ is [pseudocharacter](full-transversal-local-bounds.md).

## Proof

Use $K=X$ with its one-element outer base in the
[local lower bounds](full-transversal-local-bounds.md). This gives
both lower bounds. Since $|X'|=\mathfrak b$, the intersection has
at most $\mathfrak b$ points. To single out any one of them, take the
open complements in the subspace of all other singletons. This uses
at most $\mathfrak b$ open sets. $\blacksquare$
