---
name: Closed subsets of finite-dimensional CW-complexes have relatively open parts with compact closure
kind: general
concerns:
  properties: [cw-complex, finite-dimensional, compact]
status: lean
lean: TopologyByExample.CWComplexes.cScattered
---
## Statement

In a [finite-dimensional](../properties/finite-dimensional.md)
[CW-complex](../properties/cw-complex.md), every nonempty closed
subset has a nonempty relatively open part with compact closure.

## Proof

Every open $m$-cell contains a copy of the closed $m$-cube.
This compact subspace is closed, so its covering dimension $m$
is [at most the covering dimension of the space](closed-subspace-covering-dimension.md). Hence the cell
dimensions are bounded.

Let $F$ be nonempty and closed. Among the open cells meeting $F$
choose one, $e$, of greatest dimension $d$. We claim that
$F\setminus e$ is closed.

Indeed, in every closed cell of dimension at most $d$ other
than $\overline e$, the trace of $F\setminus e$ agrees with
that of $F$. Such a cell misses $e$ because its boundary lies in
strictly lower dimensions. In $\overline e$ the trace is just
the closed trace of $F$ on the boundary. Every higher open cell
misses $F$. Inductively, the trace on its boundary is closed,
since the boundary is compact and contained in finitely many
lower-dimensional closed cells on which the traces are closed.
Thus all closed-cell traces are closed, proving the claim by
the weak topology.

Consequently $F\cap e$ is relatively open in $F$. Its closure
lies in the compact closed cell $\overline e$. $\blacksquare$
