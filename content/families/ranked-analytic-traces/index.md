---
name: Analytic extensions of Cantor refinements
parameters: 'a space $X$ and a bijection $r$ of $X$ onto the Cantor space $B=2^{\mathbb N}$'
conditions:
  - id: continuous
    statement: '$r$ is continuous'
    lean: '(Continuous r)'
  - id: first-countable
    statement: '$X$ is first countable'
    lean: FirstCountableTopology X
  - id: compact
    statement: '$X$ is compact'
    lean: CompactSpace X
  - id: noncompact
    statement: '$X$ is noncompact'
    lean: '¬CompactSpace X'
  - id: discrete
    statement: '$X$ is discrete'
    lean: DiscreteTopology X
    implies: [first-countable]
  - id: hs
    statement: '$X$ is hereditarily separable'
    lean: TopologyByExample.HereditarilySeparableSpace X
  - id: nonseparable
    statement: '$X$ is nonseparable'
    lean: '¬TopologicalSpace.SeparableSpace X'
  - id: lindelof
    statement: '$X$ is Lindelöf'
    lean: LindelofSpace X
  - id: non-lindelof
    statement: '$X$ is not Lindelöf'
    lean: '¬LindelofSpace X'
  - id: hl
    statement: '$X$ is hereditarily Lindelöf'
    lean: HereditarilyLindelofSpace X
    implies: [lindelof]
  - id: not-hl
    statement: '$X$ is not hereditarily Lindelöf'
    lean: '¬HereditarilyLindelofSpace X'
lean:
  binders: '(X : Type) [TopologicalSpace X] (r : X ≃ TopologyByExample.RankedTrace.Branch)'
  space: TopologyByExample.RankedTrace.Space r
  module: TopologyByExample.Spaces.RankedTraceStudy
references:
  - source: gauthier-2019-order-isomorphisms
    locator: 'Theorem 1.2, p. 767'
    note: 'Matching dense sets on the real line by an analytic diffeomorphism. The extension topology uses the action of all such maps.'
---
## Definition

Enumerate all finite binary words without repetition as $w_n$, starting
at $n=0$. Write $d_n(b)=1$ if $w_n$ is a prefix of the branch $b\in B$
and $d_n(b)=0$ otherwise. Put
$$
  q_0=\tfrac14,\qquad q_{n+1}=(q_n/4)^{n+2},\qquad
  e(b)=\sum_n q_nd_n(b).
$$
This [embeds $B$](results/code.md) in the line. Write $K=e[B]$.

Let $g$ range over all real analytic diffeomorphisms of the line,
with real analytic inverse. Put $j_g=g\circ e\circ r$.
The *analytic extension* $L(r)$ has underlying set $\mathbb R$.
Its topology has as a base the sets
$$
  U\setminus\bigcup_{i=1}^n j_{g_i}[F_i],
$$
where $U$ is ordinary open and each $F_i$ is closed in $X$.
Allow the empty union. Intersecting two such sets combines their
finite lists of deletions.

## Description

Each $L(r)$ is [countable dense homogeneous](values/countable-dense-homogeneous.md).
Distinct images $g[K]$ have [finite intersection](results/intersections.md).
When $r$ is continuous, every $j_g$ is a [closed embedding](results/embedding.md),
and $L(r)$ has exactly the
[hereditary separability](results/separability.md) and
[Lindelöf properties](results/covers.md) of $X$.

An [ascending grading](../../spaces/trace-extension-ascending/index.md)
gives hereditary separability without Lindelöfness.
[Reversing it](../../spaces/trace-extension-descending/index.md)
gives hereditary Lindelöfness without hereditary separability.
