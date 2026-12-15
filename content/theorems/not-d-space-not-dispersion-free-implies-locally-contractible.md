---
name: A space that is not a $d$-space and has a dispersion point is locally contractible
kind: implication
hypotheses:
- ~d-space
- ~dispersion-free
conclusion: locally-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.T096
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T096 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is not a $d$-space](../properties/d-space.md) and [has a dispersion point](../properties/dispersion-free.md), then $X$ [is locally contractible](../properties/locally-contractible.md).

## Proof

$X$ [has a dispersion point](not-has-dispersion-point-implies-dispersion-free.md), [is well-filtered](has-dispersion-point-implies-well-filtered.md), and [is not T₀](well-filtered-t0-implies-d-space.md). It follows that $X$ [is indiscrete](dispersion-point-not-t0-implies-indiscrete.md), [is hyperconnected](indiscrete-implies-hyperconnected.md), and [is biconnected](dispersion-point-implies-biconnected.md).

It follows that $X$ [is completely normal](biconnected-not-t0-implies-completely-normal.md) and [is hereditarily connected](hyperconnected-completely-normal-implies-hereditarily-connected.md). Thus $X$ [is locally contractible](hereditarily-connected-implies-locally-contractible.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not a $d$-space and has a dispersion point.
* [The double pointed cocountable topology](../spaces/double-pointed-cocountable/index.md) is not a $d$-space and is not locally contractible.
* [The Erdős star](../spaces/erdos-star/index.md) has a dispersion point and is not locally contractible.
