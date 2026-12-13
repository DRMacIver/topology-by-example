---
name: Locally countable locally metrizable spaces are locally orderable
kind: implication
hypotheses: [locally-countable, locally-metrizable]
conclusion: locally-orderable
status: lean
lean: TopologyByExample.LocallyOrderableSpace.of_countable_metrizable
---
## Statement

Locally countable locally metrizable spaces are locally orderable.

## Proof

Intersect a countable neighbourhood with a metrizable one at the same point.
The result is countable and metrizable, so it has a countable base of balls
and is $T_1$. At each centre one can choose arbitrarily small positive radii
outside the countable set of distances from that centre. The resulting balls
are clopen, so the neighbourhood is zero-dimensional and hence
[linearly orderable](zero-dimensional-second-countable-t1-implies-linearly-orderable.md). $\blacksquare$
