---
name: "Character of the first derivative at the sharp cardinal bound"
kind: general
concerns:
  properties: [compact, t2, full-transversal-dichotomy, finite-cantor-bendixson-rank]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.CompactWitness.exact_derived
---
## Statement

If $X$ satisfies [conditions $(\ast_{\mathfrak b})$](full-transversal-compact-sharp.md)
for the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$, then its [first derivative](../glossary/cantor-bendixson-derivative.md)
$X'$ has
$$
\psi(X')=\chi(X')=\mathfrak b.
$$
Here $\psi$ is [pseudocharacter](full-transversal-local-bounds.md)
and $\chi$ is [character](../spaces/tagged-level-compactum/results/character.md).

## Proof

Taking $U=X$ at a point of failure of the full transversal dichotomy
gives [$\psi(X')=\mathfrak b$](full-transversal-local-sharp.md).
An open local base in a Hausdorff space has intersection equal to
the singleton, so $\chi(X')\ge\psi(X')$.

The only nonisolated point of $X'$ is the unique point $x$ of $X''$.
The space $X'$ is closed in $X$, hence compact. In $X'$ the complement
of an open neighbourhood of $x$ is compact and consists of isolated
points, so it is finite. Conversely every finite set missing $x$
has open complement in $X'$ containing $x$. These complements give
a local base of size at most $\mathfrak b$, since $|X'|=\mathfrak b$.
Singletons suffice elsewhere. $\blacksquare$
