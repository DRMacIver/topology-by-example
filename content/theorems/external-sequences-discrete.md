---
name: 'Refinements by external sequences of subspaces of Hausdorff spaces are sequentially discrete'
kind: general
concerns:
  properties: [sequentially-discrete, t2]
status: lean
lean: TopologyByExample.SequenceApex.Trace.sequentially_discrete
---
## Statement

Every [refinement by external sequences](external-sequences-closure.md)
of a subset $X$ of a [Hausdorff](../properties/t2.md) space $Z$
is [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Any sequence converging in the refinement still converges in $Z$.
Its range together with its limit forms a compact subset $K$ of $Z$,
hence is closed there. All assigned sequences lie outside $K$,
so at each $x\in K$ the ambient open set $Z\setminus K$ gives
a refined neighbourhood meeting $K$ only in $x$. Applied at the limit,
this gives eventual equality. $\blacksquare$
