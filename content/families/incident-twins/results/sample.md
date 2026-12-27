---
name: 'Sample graphs and sequential order two'
order: 26
when: [sample]
status: lean
lean: TopologyByExample.IncidentTwins.Graph.of_sample
---
## Statement

For a sample graph $E$ is countable and $X$ is
[continuously Urysohn](../../../theorems/continuously-urysohn-weakly.md).
If $K$ is selective then $X$ is not Fréchet–Urysohn.

## Proof

There are only countably many ordered pairs within the sample
$S$. Starting with zero thresholds gives
[cutoffs after raising](thinning.md), hence
[the desired separation](sufficiency.md).

Every code in $S$ is active since each of its cylinders contains
another code in $S$. Apply selectivity to the constant sequence
of sets of lower anchors over $S$. Their projection has uncountable
closure, so there is a sequence of these anchors converging in $K$
to a point whose code differs from the code of every term.
That limit cannot be an anchor since anchors are isolated in $K$.
The active anchors therefore fail to be closed. Apply
[the sequence criterion](active.md). $\blacksquare$
