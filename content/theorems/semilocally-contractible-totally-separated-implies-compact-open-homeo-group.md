---
name: A space that is semilocally contractible and totally separated has a compact-open topological homeomorphism group
kind: implication
hypotheses:
- semilocally-contractible
- totally-separated
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T381
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T381 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is totally separated](../properties/totally-separated.md), then $X$ [has a compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [has open components](open-path-components-implies-open-components.md), and [is totally disconnected](totally-separated-implies-totally-disconnected.md). It follows that $X$ [is discrete](open-components-totally-disconnected-implies-discrete.md).

Thus $X$ [has a compact-open topological homeomorphism group](discrete-implies-compact-open-homeo-group.md). $\blacksquare$

## Examples

* [The countable power of the real line](../spaces/real-power/index.md) does not have a compact-open topological homeomorphism group and is semilocally contractible.
* [The space of rational numbers](../spaces/rationals/index.md) does not have a compact-open topological homeomorphism group and is totally separated.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is totally separated.
