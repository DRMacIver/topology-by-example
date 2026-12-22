---
name: A continuum bound for quasi-sober hereditarily Lindelöf R₀ spaces with an abelian homeomorphism group
kind: implication
hypotheses: [quasi-sober, hereditarily-lindelof, r0, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.GenericCovers.abelian
lean_proof: "@TopologyByExample.GenericCovers.abelian X t h1 h2 h3 h4"
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[R₀](../properties/r0.md) space with
[an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

If three distinct points were indistinguishable, swapping the first
with the second and swapping the first with the third would give
noncommuting homeomorphisms. Thus each class has at most two points,
and the [bound for countable classes](quasi-sober-hereditarily-lindelof-r0-small-classes.md)
applies. $\blacksquare$
