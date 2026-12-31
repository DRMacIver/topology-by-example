---
name: 'A set converges to the tip exactly when its trace is small'
status: lean
lean: TopologyByExample.Alpha.Rothberger.System.converges_iff
order: 3
---
## Statement

For $S\subseteq X=D\cup\{\infty\}$, every neighbourhood of $\infty$
contains all but finitely many points of $S$ if and only if
$S\cap D$ is [small](../index.md).

## Proof

*Small trace.* A neighbourhood of $\infty$ omits finitely many
points of each generator and hence of each finite union of generators.
Since $S\cap D$ is contained in such a union up to finitely many
points, the same conclusion holds for $S$.

*Convergence.* If $S\cap D$ is not small, it contains an infinite
orthogonal subset $B$. The open neighbourhood $X\setminus B$ of
$\infty$ then misses infinitely many points of $S$. $\blacksquare$
