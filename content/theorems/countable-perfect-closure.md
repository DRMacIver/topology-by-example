---
name: 'Countable subspaces with perfect closure'
kind: general
concerns: {properties: [countable, metrizable, has-isolated-point]}
status: lean
lean: TopologyByExample.nonempty_homeomorph_rat_of_perfect_closure
---
## Statement

A nonempty countable subset $S$ of a metrizable space with
$\overline S$ perfect is homeomorphic to $\mathbb Q$ with its
usual topology.

## Proof

If an open set met $S$ in just $x$, removing the closed singleton
$\{x\}$ would leave an open set missing $S$ and hence missing
$\overline S$. Then $x$ would be isolated in $\overline S$.
So $S$ has no isolated points. Apply
[Sierpiński's characterisation](sierpinski-rationals-characterisation.md)
to the metrizable subspace $S$. $\blacksquare$
