---
name: 'Separability without $\beta\mathbb N$ for weakly Lindelöf Čech-complete spaces with open orbits and commuting homeomorphisms'
kind: implication
hypotheses: [cech-complete, open-orbits, abelian-homeomorphism-group, weakly-lindelof, ~contains-beta-nat]
conclusion: separable
status: lean
lean: TopologyByExample.Alpha.Feathered.separable_orbits_no_beta
lean_proof: "@TopologyByExample.Alpha.Feathered.separable_orbits_no_beta X t h1 h2 h3 h4 h5"
---
## Statement

Suppose $X$ is [Čech complete](../properties/cech-complete.md)
and [weakly Lindelöf](../properties/weakly-lindelof.md) with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ contains no [copy of $\beta\mathbb N$](../properties/contains-beta-nat.md),
then $X$ is [separable](../properties/separable.md).

## Proof

Each orbit is clopen, so it is a continuous retract of $X$ and
therefore weakly Lindelöf. It
[admits a topological group structure and has pointwise countable type](cech-complete-abelian-orbit-groups.md).
As a subspace of $X$, it contains no copy of $\beta\mathbb N$, so
it is [separable](pointwise-countable-type-weakly-lindelof-group-no-beta-separable.md).
Thus $X$ is locally separable. The
[local separability theorem](locally-separable-weakly-lindelof-implies-separable.md)
gives separability of $X$.
$\blacksquare$
