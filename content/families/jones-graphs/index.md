---
name: Jones graphs
aliases: [Functions with big graphs]
parameters: 'a function $f\colon\mathbb R\to\mathbb R$ whose graph $X$ meets every closed plane set with uncountable first projection'
conditions:
  - id: rigid
    statement: '$X$ is rigid'
    lean: 'TopologyByExample.RigidSpace A.graph'
    property: rigid
  - id: additive
    statement: '$X$ is a rational vector subspace'
    lean: '(TopologyByExample.JonesGraph.Linear A.graph)'
  - id: excludes
    statement: '$X$ excludes the eligible linear relations'
    lean: '(TopologyByExample.JonesGraph.Guarded .linear A.graph)'
  - id: cdh
    statement: '$X$ is countable dense homogeneous'
    lean: 'TopologyByExample.CountableDenseHomogeneousSpace A.graph'
    property: countable-dense-homogeneous
  - id: oriented
    statement: 'every self-homeomorphism preserves the horizontal order'
    lean: '(TopologyByExample.JonesGraph.Oriented A)'
lean:
  binders: '(A : TopologyByExample.JonesGraph.Example)'
  space: '↥A.graph'
  module: TopologyByExample.Spaces.JonesOpenInversion
forms:
  subject: a Jones graph
references:
  - source: baron-2017-big-graphs
    locator: 'p. 58 and item 5, pp. 60–61'
    note: 'The Borel condition for a big graph, density, category and connectedness.'
  - source: van-mill-reed-1990-open-problems
    locator: 'Fitzpatrick and Zhou, Chapter 15, pp. 254–255'
    note: 'Connected graphs of discontinuous additive functions, called Jones groups there.'
  - source: van-mill-2013-n-homogeneity
    locator: '§6, Question 6.4, p. 868'
    note: 'Strong two-homogeneity of connected countable dense homogeneous metrizable spaces.'
---
## Definition

Let $\pi(x,y)=x$. A *Jones graph* is the graph $X\subseteq\mathbb R^2$
of a function $f\colon\mathbb R\to\mathbb R$ such that $X$ meets every
closed $C\subseteq\mathbb R^2$ with $\pi[C]$ uncountable.
Give $X$ the subspace topology. The *horizontal order* on $X$ is
the order of the first coordinates.

Call a closed relation $R\subseteq\mathbb R^2\times\mathbb R^2$
*eligible for the linear construction* if for each $B\subseteq\mathbb R$
of cardinality less than $\mathfrak c$ some $(p,q)\in R$ satisfies
\[
\pi(p)\notin B,\qquad \pi(q)-r\pi(p)\notin B\quad (r\in\mathbb Q).
\]
Say that $X$ *excludes* such a relation if some $(p,q)\in R$ has
$p\in X$ and $q\notin X$.

## Description

The intersection condition is equivalent to the
[big graph condition for Borel sets](results/borel.md).
The function is [discontinuous](results/discontinuous.md).
Each [horizontal section](results/levels.md) is a Bernstein set,
and its complement in $X$ is [totally disconnected](results/off-level.md).
Yet $X$ is [connected](values/connected.md) and even
[$\sigma$-connected](values/sigma-connected.md).
Every point is a [cut point](values/cut-point-space.md).

Every [closed subspace](results/complete-baire.md) is Baire.
All [compact subsets](results/compact.md) are countable, and $X$
is neither [K-analytic](values/k-analytic.md) nor [Menger](values/menger.md).

The first coordinates of a self-homeomorphism must either
[preserve or reverse order](results/order.md).
There are [rigid examples](results/rigid.md) and also
[additive examples](results/additive.md) which are
[strongly two-homogeneous](values/strongly-2-homogeneous.md)
but [fail countable dense homogeneity](values/not-cdh-linear.md).
Under [CH](../../axioms/ch.md) there is a
[countable dense homogeneous example](results/increasing.md)
in which [no two distinct points can be interchanged](results/no-swap.md),
and also an [additive countable dense homogeneous example](results/additive-cdh.md).
