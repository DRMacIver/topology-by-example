---
name: 'Extremal disconnectedness in the α-topology'
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: extremally-disconnected
status: lean
lean: TopologyByExample.NowhereDenseRefinement.extremallyDisconnected_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [extremally disconnected](../properties/extremally-disconnected.md)
if and only if $X$ is.

## Proof

If $X$ is extremally disconnected, each refined open set is a
[difference](nowhere-dense-refinement-difference.md) $U\setminus E$
with refined closure equal to the
[original closure of $U$](nowhere-dense-refinement-closure.md).
This is open in $X$ and hence in the refinement.

Conversely, if $X^\alpha$ is extremally disconnected, the closure of each
original open set is unchanged and clopen in the refinement. It is then
[clopen in $X$](nowhere-dense-refinement-clopen.md) as well. $\blacksquare$
