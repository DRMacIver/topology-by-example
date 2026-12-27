---
name: Row space with simultaneous decisions under CH
family: wide-matrix-powers
requires: [ch]
hypothesis: [ch, prepared, nonempty, single]
hypothesis_phrase: 'CH holds, $M$ satisfies simultaneous decisions and $A$ is a singleton'
witness:
  m: 'TopologyByExample.PowerRows.simultaneousMatrix required_pos_ch'
  A: 'Unit'
witness_proofs:
  ch: required_pos_ch
  prepared: TopologyByExample.PowerRows.prepared_ch required_pos_ch
example: 'the rows chosen by the simultaneous decision recursion under CH'
example_name: 'the row space with simultaneous decisions'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.PowerRowsProfiles
forms:
  subject: 'a row space with simultaneous decisions under CH'
---
## Definition

Assume [CH](../../axioms/ch.md). In the Cantor cube on
$\mathcal P(\omega_1)$ take a [row space](../../families/wide-matrix-powers/index.md)
satisfying the simultaneous decision condition. This is the power
with one factor. An example is given by
[choosing each row after the earlier rows have been fixed in finite tuples](../../families/wide-matrix-powers/results/recursion.md).

## Description

[Every finite power is hereditarily Lindelöf](../../families/wide-matrix-powers/results/finite-powers.md).
Consequently the row space is
[$\omega$-Lindelöf](../../families/wide-matrix-powers/values/omega-lindelof.md).
It is [zero-dimensional](../../families/wide-matrix-powers/values/zero-dimensional.md)
and [Hausdorff](../../families/wide-matrix-powers/values/t2.md), hence
regular. Thus it is [perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md)
and in particular a [$G_\delta$ space](../../theorems/perfectly-normal-implies-gdelta-space.md).
It also has a [$G_\delta$ diagonal](../../families/wide-matrix-powers/values/gdelta-diagonal.md).
Its [cardinality is $\mathfrak c$](../../families/wide-matrix-powers/values/cardinality-c.md)
and its [weight exceeds $\mathfrak c$](../../families/wide-matrix-powers/values/not-weight-at-most-c.md).
