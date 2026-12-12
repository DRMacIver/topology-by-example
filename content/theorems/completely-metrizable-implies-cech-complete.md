---
name: Completely metrizable spaces are Čech complete
kind: implication
hypotheses: [completely-metrizable]
conclusion: cech-complete
status: lean
lean: TopologyByExample.CechCompleteSpace.of_completelyMetrizable
---
## Statement

Completely metrizable spaces are Čech complete.

## Proof

For a complete compatible metric, use the balls of radius $1/n$ at
stage $n\ge1$ in the [cover criterion](cech-complete-cover-criterion.md).
An ultrafilter containing some such ball for every $n$ is Cauchy,
since these balls have diameter at most $2/n$. Thus it converges. $\blacksquare$
