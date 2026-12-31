---
name: 'A countable base from countable dispersion in a connected $R_1$ space'
kind: implication
hypotheses: [weakly-locally-compact, has-countable-dispersion-set, connected, r1]
conclusion: second-countable
status: lean
lean: TopologyByExample.DispersionNetwork.secondConnected
lean_proof: >-
  @TopologyByExample.DispersionNetwork.secondConnected X t h1 h2 h3 h4
---
## Statement

A [connected](../properties/connected.md) [$R_1$](../properties/r1.md)
space with [compact neighbourhoods](../properties/weakly-locally-compact.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [second countable](../properties/second-countable.md).

## Proof

Pass to the [Kolmogorov quotient](../operators/kolmogorov-quotient.md).
It is [Hausdorff](kolmogorov-quotient-r1.md), remains
[connected](kolmogorov-quotient-connected.md) and retains
[compact neighbourhoods](kolmogorov-quotient-weakly-locally-compact.md)
and a [countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md).
A [countable base pulls back](kolmogorov-quotient-second-countable.md).

For a compact quotient the
[$\sigma$-compact case](locally-compact-sigma-compact-connected-t2-countable-dispersion-implies-second-countable.md)
applies immediately. Otherwise take its one-point compactification.
It is [Hausdorff](one-point-compactification-t2.md) and
[connected](one-point-compactification-connected.md). Adjoining the
new point to the dispersion set [still gives a countable dispersion
set](one-point-compactification-polish-clauses.md). Apply the compact
case and restrict the base to the quotient. $\blacksquare$
