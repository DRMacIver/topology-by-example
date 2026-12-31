---
name: 'Separability from weight at most the continuum on weakly Lindelöf Čech-complete spaces with open orbits and commuting homeomorphisms'
kind: implication
hypotheses: [cech-complete, open-orbits, abelian-homeomorphism-group, weakly-lindelof, weight-at-most-c]
conclusion: separable
status: lean
lean: TopologyByExample.Alpha.Feathered.separable_of_alternatives
lean_proof: "@TopologyByExample.Alpha.Feathered.separable_of_alternatives X t h1 h2 h3 h4 (Or.inl h5)"
---
## Statement

Let $X$ be [Čech complete](../properties/cech-complete.md) with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ is [weakly Lindelöf](../properties/weakly-lindelof.md)
and has [weight at most the continuum](../properties/weight-at-most-c.md), it is
[separable](../properties/separable.md).

## Proof

Each orbit $O$ [admits a compatible topological group structure and
has pointwise countable type](cech-complete-abelian-orbit-groups.md).
Since $O$ is clopen, collapsing its complement to a point of $O$
gives a continuous retraction. Thus $O$ is weakly Lindelöf.

Weight does not increase on subspaces, so the weight of $O$ is
at most the continuum.
The [group separability theorem](pointwise-countable-type-weakly-lindelof-group-separable.md)
now gives a separable open neighbourhood for each point of $X$.
Finally, [local separability and weak Lindelöfness](locally-separable-weakly-lindelof-implies-separable.md)
give separability.
$\blacksquare$
