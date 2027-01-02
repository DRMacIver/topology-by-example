---
name: 'Analytic topologies on countable subspaces give cofinite capture on every row'
kind: general
concerns:
  properties: [countable, full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.allRowsAt_of_analytic_subspaces
---
## Statement

Suppose each nonempty countable subspace $D$ of $X$ has a
surjection $e\colon\mathbb N\to D$ such that
$$
 \{e^{-1}(U)\mid U\text{ is open in } D\}
$$
is [analytic](../glossary/analytic-and-projective-sets.md) in
$2^{\mathbb N}$, identifying sets with their characteristic
functions.

Then [cofinite capture on every row](transversal-all-rows.md)
holds at every point $x\in X$. Thus, given countably infinite
rows converging to $x$, suppose that after every thinning some
set converging to $x$ meets every thinned row. A single set
converging to $x$ then contains all but finitely many points of
each original row. Overlapping rows are allowed.

## Proof

Fix $x\in X$ and an injection $f\colon\mathbb N\to X$ with
$x\in D=f[\mathbb N]$. Take $e$ as in the statement and write
$f=e\circ r$ as a map into $D$. Taking the preimage under
$r\colon\mathbb N\to\mathbb N$ gives a continuous map on the
codes since each output bit reads one input bit. This
[change of enumeration](transversal-analytic-subspaces.md)
preserves analyticity. The open codes read by $f$ are identical
in $D$ and $X$ by the subspace topology.

Consequently the sets of indices whose images miss a neighbourhood
of $x$ form an [analytic family](transversal-analytic-open-codes.md).
As this works for every such $f$, the
[analytic criterion on countable supports](transversal-all-rows-analytic.md)
applies. $\blacksquare$
