---
name: 'Open orbits and $\alpha_{1.5}$ under coherence and well-filteredness'
kind: implication
hypotheses: [weakly-first-countable, r0, coherent, well-filtered, open-orbits, alpha-1-5]
conclusion: alpha-1
status: lean
lean: TopologyByExample.KolmogorovQuotient.alpha_of_open_orbits
lean_proof: >-
  @TopologyByExample.KolmogorovQuotient.alpha_of_open_orbits X t h1 h2 h5 h6
  (@TopologyByExample.KolmogorovQuotient.bounded_of_filtered X t h2 h3 h4)
---
## Statement

Let $X$ be a [weakly first countable](../properties/weakly-first-countable.md)
[coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md)
[$R_0$](../properties/r0.md) space with
[open homeomorphism orbits](../properties/open-orbits.md).
Then [$\alpha_{1.5}$](../properties/alpha-1-5.md) implies
[$\alpha_1$](../properties/alpha-1.md).

## Proof

The Kolmogorov quotient $Q$ of $X$ is [$T_1$](kolmogorov-quotient-r0.md).
It retains [coherence](kolmogorov-quotient-coherent.md)
and [well-filteredness](kolmogorov-quotient-well-filtered.md).
It is therefore [$k_2$-Hausdorff](t1-coherent-well-filtered-implies-k2-hausdorff.md)
and has [unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md).
In particular an infinite set has at most one limit, by taking a sequence of distinct points in it.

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
[weakly first countable](weak-first-countable-finite-quotient.md). It identifies
with the open subspace of $Q$ corresponding to $O$ and inherits
the bound on simultaneous limits. Hence the
[weak base theorem](weakly-first-countable-unique-sequential-limits-implies-alpha-1.md)
gives $\alpha_1$ there.
This [lifts to $O$](kolmogorov-quotient-alpha-1.md).

Every set converging to a point of $O$ is almost contained in $O$.
Intersecting each given set with $O$ therefore costs only finitely
many points per set, and the amalgamation in $O$ works in $X$.
$\blacksquare$
