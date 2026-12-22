---
name: Span of branch indicators with uniform convergence on marked branches
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchVectors.Space
  module: TopologyByExample.Spaces.LeafBundle012
forms:
  subject: the span of branch indicators
---
## Definition

Let $T$ be the tree of finite binary strings and let $C=2^{\mathbb N}$
be its set of infinite branches. Write $t|n$ for the length $n$ prefix
of $t\in C$. [Choose a set of marked branches](results/marking.md)
$L\subseteq C$ of cardinality $\aleph_1$ such that every nonempty
closed subset of $C^{\mathbb N}$ contains a point at which each
coordinate projection taking a marked value is locally constant
on the subset.

For each $t\in C$ let $e_t:T\to\mathbb R$ be the indicator of the
nodes on $t$. Take the real span $X$ of all the $e_t$, with the
topology of pointwise convergence on $T$ and uniform convergence
along each marked branch. Explicitly, use the subspace topology
given by the injection
$$
X\longrightarrow \mathbb R^T\times\prod_{a\in L}\ell^\infty(\mathbb N),
\qquad
x\longmapsto\left(x,\big((x(a|n))_{n\in\mathbb N}\big)_{a\in L}\right).
$$
The sequences on the right are bounded because each vector is a finite
linear combination of indicators.

## Description

This [Hausdorff](t2.md) [real topological vector space](real-tvs-topology.md)
has [no cut point](has-cut-point.md) and
[fails cozero complementation](cozero-complemented.md).
The [proof under Martin's axiom at $\aleph_1$](results/cozero.md)
uses only the cardinality of the set of marks.
