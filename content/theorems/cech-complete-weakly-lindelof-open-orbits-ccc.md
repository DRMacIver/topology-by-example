---
name: 'The countable chain condition for weakly Lindelöf Čech-complete spaces with open orbits and commuting homeomorphisms'
kind: implication
hypotheses: [cech-complete, open-orbits, abelian-homeomorphism-group, weakly-lindelof]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.Alpha.Feathered.ccc_orbits
lean_proof: "@TopologyByExample.Alpha.Feathered.ccc_orbits X t h1 h2 h3 h4"
---
## Statement

Suppose $X$ is [Čech complete](../properties/cech-complete.md)
and [weakly Lindelöf](../properties/weakly-lindelof.md) with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Then $X$ satisfies the
[countable chain condition](../properties/countable-chain-condition.md).

## Proof

Each orbit is clopen. Collapsing its complement to a point of the
orbit gives a continuous retraction, so each orbit is weakly Lindelöf.
It [admits a topological group structure and has pointwise countable type](cech-complete-abelian-orbit-groups.md),
hence satisfies the [countable chain condition](pointwise-countable-type-weakly-lindelof-group-ccc.md).
Thus $X$ satisfies the countable chain condition locally, and
[weak Lindelöfness makes this global](locally-ccc-weakly-lindelof-implies-countable-chain-condition.md).
$\blacksquare$
