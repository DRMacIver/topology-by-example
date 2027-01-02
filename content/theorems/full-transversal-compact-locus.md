---
name: "Recognising the point of failure by the second derivative"
kind: general
concerns:
  properties: [compact, t2, finite-cantor-bendixson-rank, full-transversal-dichotomy, alpha-2]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.CompactWitness.failure_locus
---
## Statement

Let $X$ satisfy [conditions $(\ast_\kappa)$](full-transversal-compact-sharp.md)
for some cardinal $\kappa$. Then
$$
\{x\in X\mid\text{the full transversal dichotomy fails at }x\}=X'',
$$
where $X''$ denotes the [second derivative](../glossary/cantor-bendixson-derivative.md).

## Proof

*Every point of failure belongs to $X''$.* At any point where the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
fails, take the compact set $X$ with outer base $\{X\}$. The
[second derivative bound](full-transversal-second-derivative.md) applies.

*Every point of $X''$ is a point of failure.* The last condition
in $(\ast_\kappa)$ gives $X''=\{x\}$ for a point $x$ where the
dichotomy fails. $\blacksquare$
