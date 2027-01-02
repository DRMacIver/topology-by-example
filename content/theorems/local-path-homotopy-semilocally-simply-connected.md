---
name: 'Local homotopy of parallel paths implies semilocal simple connectivity'
kind: implication
hypotheses: [local-path-homotopy]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.semiSimple
---
## Statement

A space with [local homotopy of parallel paths](../properties/local-path-homotopy.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

At $x$, choose a neighbourhood witnessing local homotopy of parallel
paths. Compare each loop there based at $x$ with the constant path
at $x$. The resulting homotopy contracts the loop in the ambient
space while fixing its basepoint. $\blacksquare$
