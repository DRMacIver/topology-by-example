---
name: 'The successive derivatives'
order: 1
status: lean
lean: TopologyByExample.FiniteLevels.Point.derivative
---
## Statement

For every nonnegative integer $r$, the $r$th derivative of
$B_{k,n}(D)$ consists of the points $s$ with $|s|+r\le n$.
For $k\le n$, the first empty derivative occurs at $n-k+1$.

## Proof

Induct on $r$, starting with the whole space. In the $r$th
derivative a set of size $n-r$ is isolated by requiring all
its elements. If $|s|+r<n$, every basic neighbourhood of $s$
admits an extra element outside the finite list of coordinates
it tests. Adding this element gives a different point still in
the $r$th derivative. This proves the formula at $r+1$.
All sizes from $k$ to $n$ occur when $k\le n$. $\blacksquare$
