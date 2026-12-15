---
name: A space that is semilocally contractible and totally disconnected has a compact-open topological homeomorphism group
kind: implication
hypotheses:
- semilocally-contractible
- totally-disconnected
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T850
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T850 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [has a compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). Thus $X$ [has a compact-open topological homeomorphism group](discrete-implies-compact-open-homeo-group.md). $\blacksquare$

## Examples

* [The countable power of the real line](../spaces/real-power/index.md) does not have a compact-open topological homeomorphism group and is semilocally contractible.
* [The space of rational numbers](../spaces/rationals/index.md) does not have a compact-open topological homeomorphism group and is totally disconnected.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is totally disconnected.
