---
name: 'The countable chain condition in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: countable-chain-condition
status: lean
lean: TopologyByExample.NowhereDenseRefinement.ccc_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ satisfies the [countable chain condition](../properties/countable-chain-condition.md)
if and only if $X$ does.

## Proof

An original cellular family remains cellular. Conversely, the original
interiors of a family of pairwise disjoint nonempty refined open sets
are still pairwise disjoint and nonempty. In particular they are
distinct, so this family has the same cardinality. $\blacksquare$
