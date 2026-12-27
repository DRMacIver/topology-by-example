---
name: Bernstein subsets of real Banach spaces
aliases: [Bernstein partitions, Bernstein sets]
parameters: 'a nontrivial separable real Banach space $V$ and a Bernstein set $X\subseteq V$'
conditions:
  - id: line
    statement: '$V$ is homeomorphic to the real line'
    lean: 'Nonempty (V ≃ₜ ℝ)'
  - id: higher
    statement: 'the real dimension of $V$ is greater than one'
    lean: '1 < Module.rank ℝ V'
  - id: rigid
    statement: '$X$ is rigid'
    lean: 'TopologyByExample.RigidSpace A.val'
    property: rigid
  - id: matched
    statement: '$X$ admits ambient matches'
    lean: '(TopologyByExample.CDHBernstein.Matched A.val)'
  - id: additive
    statement: '$X$ is an additive subgroup of $V$'
    lean: '(TopologyByExample.BernsteinGroup.Additive A.val)'
  - id: rational
    statement: '$X$ is closed under rational dilations'
    lean: '(TopologyByExample.BernsteinGroup.RationalClosed A.val)'
  - id: splits
    statement: '$X$ splits all eligible closed relations'
    lean: '(TopologyByExample.BernsteinGroup.Splits A.val)'
lean:
  binders: '(V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V] [TopologicalSpace.SeparableSpace V] [Nontrivial V] (A : TopologyByExample.CDHBernstein.Color V)'
  space: '↥A.val'
  module: TopologyByExample.Spaces.BernsteinGroupRational
forms:
  subject: a Bernstein subset of a nontrivial separable real Banach space
references:
  - source: agostini-medini-zdomskyy-2025-cdh-groups
    locator: '§2, p. 3 and §4, p. 5'
    note: 'Bernstein sets in Cantor space and the construction of Baldwin and Beaudoin.'
  - source: medini-2014-products-cdh
    locator: '§2, pp. 3–5 and §3, pp. 5–6'
    note: 'Matching dense sets and extending families of homeomorphisms in Cantor space.'
---
## Definition

A *Bernstein set* in $V$ is a subset $X$ such that both $X$ and $V\setminus X$
meet every uncountable closed subset of $V$. Give $X$ the subspace topology.

Say that $X$ *admits ambient matches* if for every pair $D,E\subseteq X$
of countable dense subsets of $V$ there is a homeomorphism $h$ of $V$ with
$h[X]=X$ and $h[D]=E$.

Call a relation $R\subseteq V^2$ *eligible* if for every $A\subseteq V$
of size less than $\mathfrak c$ there is a pair $(x,y)\in R$ with
$x\notin A$ and $y-qx\notin A$ for every $q\in\mathbb Q$.
Say that $X$ *splits* $R$ if there is a pair $(x,y)\in R$ with $x\in X$
and $y\notin X$.

## Description

Every nonempty open subset of $X$ has [size continuum](results/open-size.md),
yet every [compact subset](results/compact.md) is countable.
Every [closed subspace](results/complete-baire.md) is Baire and $X$
[fails the Menger property](values/menger.md).

In the line $X$ is [strongly zero-dimensional](../../theorems/embeddable-in-real-line-nowhere-locally-compact-implies-strongly-zero-dimensional.md)
by [embeddability](values/embeddable-in-real-line.md) and
[nowhere local compactness](values/nowhere-locally-compact.md).
In higher dimension $X$ is [locally connected](values/locally-connected.md)
and [stays connected](results/deletions.md) after deletion of fewer than
continuum many points, although it is [punctiform](values/punctiform.md).

There is a partition into [two rigid Bernstein sets](results/rigid-partition.md).
Under the continuum hypothesis there is also a partition in which both sets
[admit ambient matches](results/ambient-partition.md) and hence are
[countable dense homogeneous](values/countable-dense-homogeneous.md).

Every countable subset of $V$ lies in
[a Bernstein rational subspace](results/splitting-group.md)
that splits every eligible closed relation.
This prevents [countable dense homogeneity](values/not-cdh.md).
In dimension greater than one these subspaces are
[σ-connected](values/sigma-connected.md) and their self-homeomorphisms
are exactly the [rational dilations and translations](results/classification.md)
$x\mapsto qx+b$ with $q\ne0$ and $b\in X$.

Under the continuum hypothesis every countable subset of the line also
lies in [a Bernstein subgroup admitting real analytic matches](results/analytic-group.md).
This yields a [crowded Baire countable dense homogeneous group without
a Cantor copy](results/no-cantor-group.md).
