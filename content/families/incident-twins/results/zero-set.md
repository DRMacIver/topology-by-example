---
name: 'A zero-set diagonal'
order: 4
status: lean
lean: TopologyByExample.IncidentTwins.Graph.zero_diagonal
---
## Statement

There is a continuous $d:X^2\to\mathbb R$ with
$d^{-1}(0)=\Delta_X$.

## Proof

Take a compatible metric on the sequence space of
[keys](keys.md). Use the distance between the keys of two points
except on [the clopen union of opposite tails](rectangles.md)
with all thresholds zero, where the value is one. This gives a
continuous function. No point belongs simultaneously to the two
tails with opposite labels, so the diagonal is untouched. Every
pair of distinct points with equal keys lies in the clopen union. $\blacksquare$
