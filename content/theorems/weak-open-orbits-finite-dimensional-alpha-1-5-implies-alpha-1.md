---
name: 'Open orbits and $\alpha_{1.5}$ under finite dimension'
kind: implication
hypotheses: [weakly-first-countable, r0, finite-dimensional, open-orbits, alpha-1-5]
conclusion: alpha-1
status: lean
lean: TopologyByExample.KolmogorovQuotient.alpha_of_open_orbits
lean_proof: >-
  @TopologyByExample.KolmogorovQuotient.alpha_of_open_orbits X t h1 h2 h4 h5
  (@TopologyByExample.KolmogorovQuotient.bounded_of_dimension X t h2 h3)
---
## Statement

Let $X$ be a [weakly first countable](../properties/weakly-first-countable.md)
[finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space with
[open homeomorphism orbits](../properties/open-orbits.md).
Then [$\alpha_{1.5}$](../properties/alpha-1-5.md) implies
[$\alpha_1$](../properties/alpha-1.md).

## Proof

The Kolmogorov quotient $Q$ of $X$ is [$T_1$](kolmogorov-quotient-r0.md).
The quotient [retains finite dimension](kolmogorov-quotient-finite-dimensional.md).
Hence it has a [finite bound on simultaneous limits](finite-dimension-simultaneous-limits.md).

Fix an orbit $O$. Each indistinguishability class meeting $O$
lies inside it since $O$ is open. Homeomorphisms carrying one point
of $O$ to another map the corresponding classes bijectively onto
one another.

*Infinite classes.* The orbit
[inherits $\alpha_{1.5}$](alpha-properties-hereditary.md).
The [indistinguishable copies argument](alpha-1-5-infinite-fibres.md)
gives $\alpha_1$ in $O$.

*Finite classes.* Restrict a weak base to $O$ by intersecting its
sets with $O$. This gives a weak base since $O$ is open and the
original sets at each of its points eventually lie in $O$.
Thus the Kolmogorov quotient of $O$ is
[weakly first countable](weak-base-finite-quotient.md). It identifies
with the open subspace of $Q$ corresponding to $O$ and inherits
the bound on simultaneous limits. For its weak base the
[simultaneous limits lemma](weak-base-many-limits.md) shows that each
weak basic set at a point contains almost every member of every set
converging to that point. Intersecting the $n$th given set with the
$n$th weak basic set and taking the union therefore gives $\alpha_1$,
as in the [finite-dimensional proof](weakly-first-countable-t1-finite-dimensional-implies-alpha-1.md).
This [lifts to $O$](kolmogorov-quotient-alpha-1.md).

Every set converging to a point of $O$ is almost contained in $O$.
Intersecting each given set with $O$ therefore costs only finitely
many points per set, and the amalgamation in $O$ works in $X$.
$\blacksquare$
