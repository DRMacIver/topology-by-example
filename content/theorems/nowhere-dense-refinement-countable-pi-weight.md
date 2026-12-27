---
name: 'Countable $\pi$-weight in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: countable-pi-weight
status: lean
lean: TopologyByExample.NowhereDenseRefinement.countablePiWeight_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ has [countable $\pi$-weight](../properties/countable-pi-weight.md)
if and only if $X$ does.

## Proof

An original $\pi$-base works in the refinement since each nonempty
refined open set contains a nonempty original open set.
Conversely, the original interiors of members of a refined $\pi$-base
are nonempty and refine every nonempty original open set from inside.
Neither operation increases cardinality. $\blacksquare$
