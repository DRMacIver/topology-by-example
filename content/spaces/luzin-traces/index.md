---
name: Ψ-space of a Luzin family with separated initial segments
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.PsiPartitions.Data.nontrivial
    lean_proof: TopologyByExample.PsiPartitions.Data.nontrivial TopologyByExample.LuzinTraces.exampleFamily.data
lean:
  type: TopologyByExample.LuzinTraces.Space
  module: TopologyByExample.Spaces.LuzinRecursion
forms:
  subject: the Ψ-space of a Luzin family with separated initial segments
---
## Definition

Fix a family $(A_i)_{i<\omega_1}$ of infinite subsets of $\mathbb N$
with pairwise finite intersections, where $\omega_1$ is the first
uncountable ordinal. Require two further properties.

* For each $i<\omega_1$ there is a set $S_i\subseteq\mathbb N$ with
  $A_j\setminus S_i$ finite for $j\le i$ and $A_j\cap S_i$ finite
  for $j>i$.
* For each $i<\omega_1$ and finite $F\subseteq\mathbb N$, all but
  finitely many $j<i$ satisfy $(A_j\cap A_i)\setminus F\ne\varnothing$.

The first property separates the initial segments. The second is
the *Luzin condition*. Such a family can be
[constructed by transfinite recursion](results/construction.md).

Form the [Ψ-space](../../families/psi-spaces/index.md) by adjoining
a distinct point $p_i$ to $\mathbb N$ for each $i<\omega_1$.
Call $p_i$ a *tip* and $A_i$ its *trace*. The natural numbers are
isolated. Give $p_i$ the basic neighbourhoods
$$
\{p_i\}\cup(A_i\setminus F),\qquad F\subseteq\mathbb N\text{ finite}.
$$
Intersecting two of these neighbourhoods amounts to taking the
union of the finite exclusions. Every other point of such a
neighbourhood is isolated.

## Description

The initial segments give [pseudonormality](pseudonormal.md).
The Luzin condition prevents two [disjoint open sets](results/disjoint-open-sets.md)
from both containing uncountably many tips. In particular the space
is [functionally countable](functionally-countable.md).
It has [compact neighbourhoods](weakly-locally-compact.md) and is
[first countable](first-countable.md) and [Hausdorff](t2.md), yet
it is [not collectionwise Hausdorff](collectionwise-hausdorff.md).
