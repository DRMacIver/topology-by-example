---
name: A continuum bound for quasi-sober hereditarily Lindelöf R₀ spaces with countably many homeomorphisms
kind: implication
hypotheses: [quasi-sober, hereditarily-lindelof, r0, countable-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.GenericCovers.countable
lean_proof: "@TopologyByExample.GenericCovers.countable X t h1 h2 h3 h4"
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[R₀](../properties/r0.md) space with
[countably many homeomorphisms](../properties/countable-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Swapping any two indistinguishable points preserves every open set.
Thus each class of indistinguishable points lies in a single orbit
and is countable. Apply the
[bound for countable classes](quasi-sober-hereditarily-lindelof-r0-small-classes.md).
$\blacksquare$
