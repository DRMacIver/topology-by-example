---
name: "Weakly σ-discrete"
role: secondary
counted: false
lean: TopologyByExample.WeaklySigmaDiscreteSpace X
lean_invariant: TopologyByExample.WeaklySigmaDiscreteSpace.invariant
forms:
  adjective: "weakly σ-discrete"
  predicate: "is weakly σ-discrete"
  negation: "is not weakly σ-discrete"
  plural: "are weakly σ-discrete"
  plural_negation: "are not weakly σ-discrete"
---
## Definition

A space $X$ is **weakly σ-discrete** if $X=\bigcup_{n\in\mathbb N}D_n$
for [discrete](discrete.md) subspaces $D_n$ such that
$\bigcup_{i<n}D_i$ is closed for every $n$.

## Motivation

The closed initial segments give more structure than a general
[σ-discrete](sigma-discrete.md) cover. They ensure that
[each singleton is locally closed](../theorems/weakly-sigma-discrete-implies-t-d.md).
In a normal space they also give
[clopen separation of disjoint closed sets](../theorems/normal-weakly-sigma-discrete-imply-ultranormal.md).
If each $D_n$ is itself closed, the initial segments are automatically
closed, giving the stronger [σ-closed-discrete](sigma-closed-discrete.md)
condition.
