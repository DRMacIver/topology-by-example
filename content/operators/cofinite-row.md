---
name: Cofinite row extension
arity: 1
lean: TopologyByExample.CofiniteRow {arg1}
notation: 'C_\omega({arg1})'
phrase: the cofinite row extension of {arg1}
---
## Definition

Adjoin to $X$ a sequence of distinct points $D=\{d_n:n\in\mathbb N\}$
disjoint from $X$. In the **cofinite row extension** $C_\omega(X)$,
a set $U$ is open if $U\cap X$ is open in $X$ and, whenever
$U\cap X\ne\varnothing$, the set $D\setminus U$ is finite.
Arbitrary unions and finite intersections preserve these conditions.

The set $D$ is open and discrete. Each open set $V$ in $X$ is the trace
of the open set $V\cup D$, so $X$ is a closed subspace with its original
topology. The sequence $(d_n)$ converges to every point of $X$.

## Notes

When $X$ is nonempty, the common convergent sequence makes the extension
[pseudocompact](../theorems/cofinite-row-pseudocompact.md).
The extension also preserves several
[convergence properties](../theorems/cofinite-row-convergence.md).
