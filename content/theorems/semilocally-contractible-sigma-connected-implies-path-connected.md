---
name: A space that is semilocally contractible and σ-connected is path connected
kind: implication
hypotheses:
- semilocally-contractible
- sigma-connected
conclusion: path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T388
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T388 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is σ-connected](../properties/sigma-connected.md), then $X$ [is path connected](../properties/path-connected.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md) and [is connected](sigma-connected-implies-connected.md). Thus $X$ [is path connected](open-path-components-connected-implies-path-connected.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not path connected and is semilocally contractible.
* [The K-topology on the real line](../spaces/k-topology/index.md) is not path connected and is σ-connected.
* [The real line](../spaces/real-line/index.md) is semilocally contractible and is σ-connected.
