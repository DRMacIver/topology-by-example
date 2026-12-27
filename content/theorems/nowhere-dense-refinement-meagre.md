---
name: 'Meagre sets in the α-topology'
kind: general
concerns:
  operators: [nowhere-dense-refinement]
  properties: [second-category]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.meagre_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
of $X$ has the same meagre sets as $X$.

## Proof

The [nowhere dense sets](nowhere-dense-refinement-nowhere-dense.md)
are unchanged. Hence their countable unions, the meagre sets, are
unchanged as well. $\blacksquare$
