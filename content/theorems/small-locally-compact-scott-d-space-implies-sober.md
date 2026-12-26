---
name: 'Locally compact Scott dcpos of cardinality less than $\mathfrak{c}$ are sober'
kind: implication
hypotheses: [scott, d-space, locally-compact, cardinality-less-than-c]
conclusion: sober
status: lean
lean: TopologyByExample.SmallScott.soberSpace
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) and
[cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md)
is [sober](../properties/sober.md).

## Proof

Each open neighbourhood of a point contains a compact neighbourhood $M$
of that point. Since $|M|<\mathfrak{c}$ and the upward closure of $M$ is
still a neighbourhood, the
[sobriety criterion for small compact generators](small-compact-basis-scott-d-space-implies-sober.md)
applies. $\blacksquare$

The bound on the cardinality cannot simply be dropped.
[He's locally compact dcpo](../spaces/he-dcpo/index.md) has the Scott
topology but is [not sober](../spaces/he-dcpo/sober.md).
