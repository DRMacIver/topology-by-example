---
name: 'External sequences destroy nontrivial convergent sequences'
kind: general
concerns:
  properties: [sequentially-discrete, t2]
status: lean
lean: TopologyByExample.SequenceApex.Trace.sequentially_discrete
---
## Statement

If $X$ is a subset of a [Hausdorff](../properties/t2.md) space $Z$,
its [refinement by external sequences](external-sequences-closure.md)
is [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Any sequence converging in the refinement still converges in $Z$.
Its range together with its limit forms a compact subset $K$ of $Z$,
hence is closed there. All assigned sequences lie outside $K$,
so at each $x\in K$ the ambient open set $Z\setminus K$ gives
a refined neighbourhood meeting $K$ only in $x$. Applied at the limit,
this gives eventual equality. $\blacksquare$
