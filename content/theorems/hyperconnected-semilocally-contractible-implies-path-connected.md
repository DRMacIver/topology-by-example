---
name: A space that is hyperconnected and semilocally contractible is path connected
kind: implication
hypotheses:
- hyperconnected
- semilocally-contractible
conclusion: path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T654
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T654 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is hyperconnected](../properties/hyperconnected.md) and [is semilocally contractible](../properties/semilocally-contractible.md), then $X$ [is path connected](../properties/path-connected.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is strongly connected](hyperconnected-implies-strongly-connected.md), and [is connected](strongly-connected-implies-connected.md). Thus $X$ [is path connected](open-path-components-connected-implies-path-connected.md). $\blacksquare$

## Examples

* [The coherent row fan](../spaces/coherent-fan/index.md) is hyperconnected and is not path connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is hyperconnected and is semilocally contractible.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not path connected and is semilocally contractible.
