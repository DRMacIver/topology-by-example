---
name: Approximating Cantor-valued maps with finitely many prescribed values
kind: general
status: lean
lean: TopologyByExample.MetricZFC.refine_map
concerns:
  properties: [compact, metrizable, zero-dimensional]
  spaces: [cantor-set]
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[zero-dimensional](../properties/zero-dimensional.md) metric space and
$C$ the middle-thirds [Cantor set](../spaces/cantor-set/index.md).
Let $F\subseteq X$ be finite and $E\subseteq X\times C$ closed, with each
section $E_x=\{t\in C:(x,t)\in E\}$ nowhere dense in $C$.

Every continuous $f:X\to C$ can be approximated uniformly, to any positive
accuracy, by continuous maps $g:X\to C$ with nowhere dense range such that
$g|_F=f|_F$ and, for every $x\notin F$,
$$
g(x)\notin E_x,\qquad g^{-1}(\{g(x)\})=\{x\}.
$$

## Proof

Use the complete space of continuous maps agreeing with $f$ on $F$, with
the uniform metric. For every clopen $A$ disjoint from $F$, require the graph
over $A$ to miss $E$, and require $g(A)$ and $g(X\setminus A)$ to be disjoint.
These are open conditions by compactness. There are only countably many
clopens, since each is a finite union of elements of a countable base.

The first condition is dense. Given a map and an error bound, at each
$x\in A$ choose a value near its current value but outside $E_x$. This
constant choice works in a neighbourhood of $x$ by continuity and closedness
of $E$. Refine the resulting cover of $A$ to a finite clopen partition and
use one choice per cell, leaving the map unchanged off $A$.

For the second condition take a finite clopen partition refining
$\{A,X\setminus A\}$, separating the points of $F$ and making the oscillation
on each cell smaller than half the error bound. Use the prescribed value
on every cell meeting $F$. Pick a nearby value on each remaining cell,
avoiding the prescribed values and the other choices. This is possible
because every nonempty open subset of $C$ is infinite.

Finally choose a countable dense subset of $C$ missing $f(F)$. For each of
its points, omission from the range is open by compactness and dense by
the same finite approximation. Baire's theorem gives all these conditions
simultaneously on a dense set of maps. The compact range then has empty
interior. For $x\notin F$ and $y\ne x$, a clopen neighbourhood of $x$
disjoint from $F\cup\{y\}$ gives both required conclusions. $\blacksquare$
