---
name: 'Cluster points of converging sequences'
kind: general
concerns:
  properties: [weak-hausdorff, pseudoradial, unique-sequential-limits]
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.eq_cluster
---
## Statement

Suppose the range of each converging sequence in $X$, together with
its limit, is closed. Every cluster point of a converging sequence
equals its limit.

The hypothesis holds for [weak Hausdorff spaces](weak-hausdorff-closed-sequences.md)
and for [pseudoradial spaces with unique sequential limits](pseudoradial-us-closed-sequences.md).

## Proof

Constant sequences show that singletons are closed. If $s_n\to x$ and
$y\ne x$, choose a tail avoiding $y$. This tail with $x$ adjoined
is closed, so its complement is a neighbourhood of $y$ missing the
tail. Thus $y$ cannot be a cluster point. $\blacksquare$
