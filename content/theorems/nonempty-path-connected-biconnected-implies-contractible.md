---
name: Nonempty path-connected biconnected spaces are contractible
kind: implication
hypotheses: [path-connected, biconnected]
conclusion: contractible
conditions: [nonempty]
status: lean
lean: TopologyByExample.BiconnectedSpace.contractible
---
## Statement

Every nonempty [path-connected](../properties/path-connected.md)
[biconnected](../properties/biconnected.md) space is
[contractible](../properties/contractible.md).

## Proof

If $X$ is $T_1$, it is [totally path disconnected](t1-biconnected-implies-totally-path-disconnected.md)
and therefore a singleton. If $X$ fails $T_1$ and has no dispersion
point, it has a [generic point](not-t1-biconnected-not-dispersion-implies-has-generic-point.md).
Finally, if $X$ has a dispersion point, the
[neighbourhood dichotomy](path-connected-dispersion-point-dichotomy.md)
makes that point either generic or focal. A space with a
[generic point](has-generic-point-implies-contractible.md) or a
[focal point](has-focal-point-implies-contractible.md) is contractible. $\blacksquare$
