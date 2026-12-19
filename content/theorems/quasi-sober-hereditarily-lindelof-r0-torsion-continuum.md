---
name: A continuum bound for quasi-sober hereditarily Lindelöf R₀ spaces with a torsion homeomorphism group
kind: implication
hypotheses: [quasi-sober, hereditarily-lindelof, r0, torsion-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.GenericCovers.torsion
lean_proof: "@TopologyByExample.GenericCovers.torsion X t h1 h2 h3 h4"
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[R₀](../properties/r0.md) space with
[a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

An infinite class of indistinguishable points would contain distinct
points $x_n$ indexed by $\mathbb Z$. Sending $x_n$ to $x_{n+1}$ and
fixing all other points would preserve each open set, giving a
homeomorphism of infinite order. Thus each class is finite, and the
[bound for countable classes](quasi-sober-hereditarily-lindelof-r0-small-classes.md)
applies. $\blacksquare$
