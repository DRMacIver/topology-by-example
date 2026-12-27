---
name: Toronto spaces of cardinality $\aleph_1$ are semilocally simply connected
kind: implication
hypotheses: [toronto, cardinality-aleph-one]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.TorontoSpace.semiSimple_of_aleph_one
---
## Statement

Every [Toronto space](../properties/toronto.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) is
[semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

If all paths are constant the
[loop condition is automatic](totally-path-disconnected-implies-semilocally-simply-connected.md).
Otherwise the space is
[path connected](infinite-toronto-not-totally-path-disconnected-implies-path-connected.md)
and hence [contractible](toronto-aleph-one-path-connected-implies-contractible.md).
In either case one may take the whole space as the neighbourhood at
every point. $\blacksquare$
