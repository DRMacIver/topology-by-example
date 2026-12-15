---
name: A space that is a cut-point space and semilocally contractible is path connected
kind: implication
hypotheses:
- cut-point-space
- semilocally-contractible
conclusion: path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T830
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T830 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is a cut-point space](../properties/cut-point-space.md) and [is semilocally contractible](../properties/semilocally-contractible.md), then $X$ [is path connected](../properties/path-connected.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [has a cut point](cut-point-space-implies-has-cut-point.md), and [is connected](has-cut-point-implies-connected.md). Thus $X$ [is path connected](open-path-components-connected-implies-path-connected.md). $\blacksquare$

## Examples

* [The K-topology on the real line](../spaces/k-topology/index.md) is a cut-point space and is not path connected.
* [The real line](../spaces/real-line/index.md) is a cut-point space and is semilocally contractible.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not path connected and is semilocally contractible.
