---
name: A continuous real function covering an interval
order: 9
status: lean
lean: TopologyByExample.LevelRefinement.Beta.interval
---
## Statement

There is a continuous $g:X_h\to\mathbb R$ whose range contains $[0,5]$.

## Proof

Take a sequence dense in $[0,5]$ and send the $n$th principal point
to its $n$th term. This map
[extends continuously](../../../spaces/stone-cech-naturals/results/universal-property.md)
over $\beta\mathbb N$ with values in $[0,5]$. Its image is compact and
dense there, hence is the whole interval. The map remains continuous on
$X_h$ since every ordinary open set is still open. $\blacksquare$
