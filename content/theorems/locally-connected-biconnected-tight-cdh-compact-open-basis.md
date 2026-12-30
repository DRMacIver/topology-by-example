---
name: A compact open basis from biconnectedness, CDH and countable tightness
kind: implication
hypotheses: [biconnected, countable-dense-homogeneous, locally-connected, countable-tightness, limit-point-compact]
conclusion: compact-open-basis
status: lean
lean: TopologyByExample.ThinCDH.compact_open
---
## Statement

Suppose $X$ is [biconnected](../properties/biconnected.md),
[countable dense homogeneous](../properties/countable-dense-homogeneous.md),
[locally connected](../properties/locally-connected.md),
[countably tight](../properties/countable-tightness.md) and
[limit point compact](../properties/limit-point-compact.md).
Then $X$ has a [compact open basis](../properties/compact-open-basis.md).

## Proof

Otherwise $X$ has at least two points and is
[hyperconnected](locally-connected-biconnected-cdh-hyperconnected.md).
It is then [$\omega$-resolvable](hyperconnected-cdh-omega-resolvable.md),
so [resolvable](omega-resolvable-implies-resolvable.md). But the
[biconnectedness obstruction](biconnected-cdh-hyperconnected-irresolvable.md)
rules this out. $\blacksquare$
