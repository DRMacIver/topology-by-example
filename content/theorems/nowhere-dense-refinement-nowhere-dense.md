---
name: 'Nowhere dense sets in the α-topology'
kind: general
concerns:
  operators: [nowhere-dense-refinement]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.nowhereDense_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
of $X$ has the same nowhere dense sets as $X$.

## Proof

A set is nowhere dense exactly when its complement contains a dense
open set. An original dense open set stays [dense](nowhere-dense-refinement-dense.md)
and open. Conversely, if $V$ is dense and open in the refinement,
then $V$ is dense in $X$ and lies in the
[closure of its original interior](nowhere-dense-refinement-open.md).
Thus this interior is an original dense open set contained in $V$. $\blacksquare$
