---
name: 'Isolated points in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: has-isolated-point
status: lean
lean: TopologyByExample.NowhereDenseRefinement.hasIsolated_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ has an [isolated point](../properties/has-isolated-point.md)
if and only if $X$ does.

## Proof

Each original open singleton stays open. Conversely, a singleton
open in $X^\alpha$ contains a nonempty original open set by the
[criterion for α-openness](nowhere-dense-refinement-open.md).
This open set must be the singleton itself. $\blacksquare$
