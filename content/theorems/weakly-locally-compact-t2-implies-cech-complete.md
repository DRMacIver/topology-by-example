---
name: Weakly locally compact Hausdorff spaces are Čech complete
kind: implication
hypotheses: [weakly-locally-compact, t2]
conclusion: cech-complete
status: lean
lean: TopologyByExample.CechCompleteSpace.of_weaklyLocallyCompact
---
## Statement

Weakly locally compact Hausdorff spaces are Čech complete.

## Proof

Such a space is Tychonoff by local compactness and the Hausdorff axiom.
Use compact neighbourhoods at every stage of the
[cover criterion](cech-complete-cover-criterion.md). An ultrafilter
containing a compact neighbourhood converges to a point of it. $\blacksquare$
