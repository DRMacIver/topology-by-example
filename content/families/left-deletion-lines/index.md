---
name: Left deletion lines
parameters: 'a family $\mathcal I=(\mathcal I_x)_{x\in\mathbb R}$ of ideals of subsets of the line'
conditions:
  - id: thin
    statement: 'every small set has empty ordinary interior'
    lean: '(TopologyByExample.LeftDeletion.Thin I)'
  - id: enlargement
    statement: 'each allowed deletion has a small open enlargement on the left'
    lean: '(TopologyByExample.LeftDeletion.Expandable I)'
  - id: small-trace
    statement: 'the closed trace of the Cantor staircase is small at every point'
    lean: '(TopologyByExample.LeftDeletion.TraceSmall I)'
  - id: countable
    statement: 'the small sets are the countable sets'
    lean: 'I = TopologyByExample.LeftDeletion.countable'
    implies: [thin]
    implies_proof: 'by subst I; exact TopologyByExample.LeftDeletion.thin_countable'
  - id: meagre
    statement: 'the small sets are the meagre sets'
    lean: 'I = TopologyByExample.LeftDeletion.category'
    implies: [thin, small-trace]
    implies_proof: 'by subst I; first | exact TopologyByExample.LeftDeletion.thin_category | exact TopologyByExample.LeftDeletion.trace_category'
  - id: null-sets
    statement: 'the small sets are the Lebesgue null sets'
    lean: 'I = TopologyByExample.LeftDeletion.null'
    implies: [thin, small-trace]
    implies_proof: 'by subst I; first | exact TopologyByExample.LeftDeletion.thin_null | exact TopologyByExample.LeftDeletion.trace_null'
  - id: dyadic
    statement: 'smallness is given by the dyadic sum'
    lean: 'I = TopologyByExample.LeftDeletion.vanMill'
    implies: [enlargement, small-trace]
    implies_proof: 'by subst I; first | exact TopologyByExample.LeftDeletion.expandable_vanMill | exact TopologyByExample.LeftDeletion.trace_vanMill'
lean:
  binders: '(I : TopologyByExample.LeftDeletion.Rule)'
  space: 'TopologyByExample.LeftDeletion.Line I'
  module: TopologyByExample.Spaces.LeftExtraStudy
forms:
  subject: a left deletion line
references:
  - source: van-mill-2013-n-homogeneity
    locator: '§6, pp. 867–868'
    note: 'The dyadic example and the proofs of regularity, Lindelöfness, countable dense homogeneity and failure of strong 2-homogeneity.'
  - source: van-mill-reed-1990-open-problems
    locator: 'Chapter 4, Watson, pp. 59–60, Problem 68 (136)'
    note: 'The question about assigned images of two points.'
---
## Definition

For each $x\in\mathbb R$ let $\mathcal I_x$ be a collection of subsets
of $\mathbb R$, called *small at $x$*, closed under taking subsets and
finite unions. The family $\mathcal I$ is called the *rule*.
Require that each $\mathcal I_x$ contain every countable set and no
interval $(a,x)$ with $a<x$. Also require
$$
F\in\mathcal I_x \;\Longrightarrow\; h[F]\in\mathcal I_{h(x)}
$$
whenever $h$ is an increasing homeomorphism of the ordinary line
with $h$ and $h^{-1}$ both $2$-Lipschitz.

The *left deletion line* $X_{\mathcal I}$ has underlying set
$\mathbb R$. A basic neighbourhood of $x$ is $U\setminus F$ where
$U$ is an ordinary open neighbourhood of $x$ and $F\in\mathcal I_x$
lies in $(-\infty,x)$ with $F\cup\{x\}$ closed in the ordinary line.
Such a set $F$ is an *allowed deletion at $x$*. Two basic
neighbourhoods at $x$ intersect in one of the same form. At any other
point of $U\setminus F$ there is an ordinary open neighbourhood inside
it, so the prescription gives a topology.

The *dyadic sum* defining one choice of small sets is
$$
\sum_{n\ge 0}2^n\lambda^*(F\cap[x-2^{-n},x)),
$$
where $\lambda^*$ denotes Lebesgue outer measure. Smallness at $x$
means finiteness of this sum. A *small open enlargement* of a deletion
at $x$ is an ordinary open superset lying in $(-\infty,x)$ and still
small at $x$.

## Description

Every left deletion line is [connected](values/connected.md) and
[countable dense homogeneous](values/countable-dense-homogeneous.md).
Yet [every homeomorphism preserves order](results/order.md), so even
two points [cannot be exchanged](values/bihomogeneous.md). The
[compact sets](results/compact.md) are
[countable](results/countable-compact.md), and the line
[is not $k$-Lindelöf](values/k-lindelof.md).

The [countable rule](../../spaces/left-countable-line/index.md)
gives an [$\omega$-Menger space](values/omega-menger.md).
With [meagre](../../spaces/left-meagre-line/index.md),
[null](../../spaces/left-null-line/index.md) or
[dyadic](../../spaces/left-dyadic-line/index.md) deletions,
the [closed trace of the Cantor staircase](results/trace.md)
is small at every point and
[obstructs the Menger property](values/not-menger.md).
The dyadic rule allows [small open enlargements](results/enlargement.md)
and so gives a [regular line](values/regular.md).
The other three choices [fail regularity](values/not-regular.md).
