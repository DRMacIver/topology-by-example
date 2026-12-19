---
name: "Compact factorisation tests pass under homotopy domination"
kind: general
concerns:
  properties: [compact, locally-connected, metrizable]
status: lean
lean: TopologyByExample.CurveTests.Factors.of_dominated
---
## Statement

Suppose $X\xrightarrow{a}Y\xrightarrow{b}X$ are continuous maps with
$b\circ a\simeq\mathrm{id}_X$. If $Y$ passes the
[compact factorisation test](compact-test-iteration.md) for a class
$\mathcal C$, so does $X$.

## Proof

For each map $f:A\to X$ on a test domain write
$a\circ f\simeq i\circ g$ with intermediate space in $\mathcal C$.
Then $f\simeq b\circ a\circ f\simeq (b\circ i)\circ g$. $\blacksquare$
