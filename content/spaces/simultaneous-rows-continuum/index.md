---
name: Continuum power of a row space with simultaneous decisions under CH
family: wide-matrix-powers
requires: [ch]
hypothesis: [ch, prepared, uncountable, continuum]
hypothesis_phrase: 'CH holds, $M$ satisfies simultaneous decisions and $|A|=\mathfrak c$'
witness:
  m: 'TopologyByExample.PowerRows.simultaneousMatrix required_pos_ch'
  A: 'ℝ'
witness_proofs:
  ch: required_pos_ch
  prepared: TopologyByExample.PowerRows.prepared_ch required_pos_ch
  continuum: Cardinal.mk_real
example: 'the power indexed by the reals of the rows obtained by the simultaneous decision recursion'
example_name: 'the continuum power of the simultaneous row space'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.PowerRowsProfiles
forms:
  subject: 'a continuum power of a row space with simultaneous decisions under CH'
---
## Definition

Assume [CH](../../axioms/ch.md). Take the product of $\mathfrak c$
copies of a [row space with simultaneous decisions](../simultaneous-rows/index.md).
For example use $\mathbb R$ as index set and the factor
[constructed by recursion](../../families/wide-matrix-powers/results/recursion.md).

## Description

The product has [size $2^{\mathfrak c}$](../../families/wide-matrix-powers/values/cardinality-2-to-c.md)
and [fails normality](../../families/wide-matrix-powers/values/not-normal.md).
It is [Hausdorff](../../families/wide-matrix-powers/values/t2.md) and
[zero-dimensional](../../families/wide-matrix-powers/values/zero-dimensional.md),
hence regular. It cannot be Lindelöf, since that would give
[paracompactness](../../theorems/regular-lindelof-implies-paracompact.md)
and then [normality](../../theorems/paracompact-t2-implies-normal.md).
Already [a constant tuple fails to be a $G_\delta$ point](../../families/wide-matrix-powers/values/not-gdelta-points.md).

The product satisfies the [countable chain condition](../../families/wide-matrix-powers/values/countable-chain-condition.md).
Tuples with just one exceptional coordinate give an
[uncountable discrete subspace](../../families/wide-matrix-powers/values/not-countable-spread.md).
Allowing finitely many exceptional coordinates also shows that
[countable tightness fails](../../families/wide-matrix-powers/values/not-countable-tightness.md).

A closed copy of the continuum power of the discrete naturals supplies
[a closed discrete set of size $\mathfrak c$](../../families/wide-matrix-powers/values/closed-discrete-continuum.md).
It also prevents [countable metacompactness](../../families/wide-matrix-powers/values/not-countably-metacompact.md)
and [meta-Lindelöfness](../../families/wide-matrix-powers/values/not-meta-lindelof.md).
