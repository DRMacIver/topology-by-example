---
name: 'Transferring the $\alpha$-properties by matching neighbourhoods on countable sets'
kind: general
concerns:
  properties: [countable, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.CountableTraces.alpha
---
## Statement

Suppose that for every countable subspace $S\subseteq X$ and each
$x\in S$, there is an injection $f:S\to Y$ with the following
property. The inverse images under $f$ of neighbourhoods of $f(x)$
are neighbourhoods of $x$ in $S$ and form a local base there.
The injection may depend on both $S$ and $x$.

For each $k\in\{1,1.5,2,3,4\}$, if $Y$ has $\alpha_k$ then so
does $X$.

## Proof

Given countably infinite sets $A_n$ converging to $x$ in $X$, put
$S=\{x\}\cup\bigcup_n A_n$. Take an injection $f$ as above for
this $S$ and $x$. For each $B\subseteq S$, convergence of $B$ to
$x$ is equivalent to convergence of $f[B]$ to $f(x)$, since $f$
preserves finiteness and matches the neighbourhoods at that point.

Apply $\alpha_k$ in $Y$ to the rows $f[A_n]$. They are countably
infinite and converge to $f(x)$. When $k=1.5$ they are pairwise
disjoint because the original rows are. The selected set lies
in their union, so its inverse image is countably infinite and
converges to $x$. Injectivity preserves all the row intersections
and differences, giving the required selection in $X$.
$\blacksquare$
