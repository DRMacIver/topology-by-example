---
name: Moore spaces from finite matrices
parameters: 'a set $V$ of labels with a finite set $A(x,y)\subseteq\mathbb N^2$ on each ordered pair of distinct labels'
conditions:
  - id: countable
    statement: '$V$ is countable'
    lean: 'Countable V'
    implies: [countable-stars]
    implies_proof: 'by have := A.countable_iff.mpr h_countable; exact fun _ ↦ ⟨0, Set.to_countable _⟩'
  - id: infinite
    statement: '$V$ is infinite'
    lean: 'Infinite V'
  - id: uncountable
    statement: '$V$ is uncountable'
    lean: '¬Countable V'
    implies: [infinite]
    implies_proof: 'by by_contra h; have := not_infinite_iff_finite.mp h; exact h_uncountable inferInstance'
  - id: aleph-one
    statement: '$|V|=\aleph_1$'
    lean: '#V = ℵ₁'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.MooreGraphs.Data.uncountable_of_aleph_one h_aleph_one'
  - id: aleph-two
    statement: '$|V|=\aleph_2$'
    lean: '#V = Cardinal.aleph 2'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.MooreGraphs.Data.uncountable_of_aleph_two h_aleph_two'
  - id: finite-layers
    statement: 'at each vertex, some star has finite difference from each later star'
    lean: '(A.FiniteLayers)'
    implies: [countable-stars]
    implies_proof: 'h_finite_layers.countableStars'
  - id: countable-stars
    statement: 'at each vertex there is a countable star'
    lean: '(A.CountableStars)'
    implies: [separated]
    implies_proof: 'h_countable_stars.separated'
  - id: separated
    statement: 'the cutoffs separate $V$'
    lean: '(A.Separated Set.univ)'
  - id: unseparated
    statement: 'no cutoffs separate $V$'
    lean: '¬A.Separated Set.univ'
  - id: all-pairs
    statement: 'any two disjoint subsets of $V$ have disjoint stars across them'
    lean: '(A.AllPairs)'
  - id: inseparable-sides
    statement: 'there are two inseparable sides'
    lean: '(A.InseparableSides)'
    implies: [unseparated]
    implies_proof: 'h_inseparable_sides.unseparated'
  - id: bipartite
    statement: 'the graph is bipartite'
    lean: '(A.Bipartite)'
  - id: countable-isolation
    statement: 'cutoffs isolate each countable subset of $V$'
    lean: '(A.IsolatesUpTo ℵ₀)'
  - id: small-isolation
    statement: 'cutoffs isolate each subset of $V$ of size at most $\aleph_1$'
    lean: '(A.IsolatesUpTo ℵ₁)'
    implies: [countable-isolation]
    implies_proof: 'h_small_isolation.countable'
  - id: high-crossings
    statement: 'there are high crossings above $\aleph_1$'
    lean: '(A.Crossings ℵ₁)'
lean:
  binders: '(V : Type) (A : TopologyByExample.MooreGraphs.Data V)'
  space: TopologyByExample.MooreGraphs.Data.Space A
  module: TopologyByExample.Spaces.MooreGraphExamples
references:
  - source: laberge-landver-1994-reflection
    locator: 'arXiv version 1, Theorems 1 and 2, pp. 2–4, especially the construction on p. 4'
    note: 'The vertices and isolated edges come from the finite matrices in this construction. Here both orientations are allowed and the matrices need not be downward closed.'
forms:
  subject: a Moore space from finite matrices
---
## Definition

Let $V$ be a set. For $x,y\in V$ take finite sets
$A(x,y)\subseteq\mathbb N^2$ with $A(x,x)=\varnothing$.
The points of $X(A)$ are the *vertices* $v_x$ for $x\in V$ and the
*edges* $e=(x,y,i,j)$ for $(i,j)\in A(x,y)$. The *levels* of this
edge are $i$ at $x$ and $j$ at $y$.

Each edge is isolated. Basic neighbourhoods of $v_x$ are the *stars*
$$
B(x,k)=\{v_x\}\cup
\{e:e\text{ has level at least }k\text{ at }x\},
\qquad k\in\mathbb N.
$$
For a fixed vertex the stars decrease with $k$. A *cell* $U_k(p)$
is $B(x,k)$ if $p=v_x$ and $\{p\}$ otherwise.

A *cutoff* is a function $f:V\to\mathbb N$. It *separates* $S\subseteq V$
if every edge $(x,y,i,j)$ with $x,y\in S$ satisfies
$$
i<f(x)\quad\text{or}\quad j<f(y).
$$
It *isolates* $S$ if the same test holds whenever at least one endpoint
belongs to $S$. Two sets $S,T$ have *disjoint stars across them* if there
are cutoffs $f,g$ with $B(x,f(x))\cap B(y,g(y))=\varnothing$ for every
$x\in S$ and $y\in T$.

A graph is *bipartite* if its vertices can be coloured with two colours
so that every edge has differently coloured endpoints.
There are *high crossings above* $\kappa$ if for any $S,T\subseteq V$
of size greater than $\kappa$ and any $n\in\mathbb N$ some edge from $S$
to $T$ has both levels at least $n$.

Two *inseparable sides* are disjoint copies of a set $W$ in $V$
such that, for some infinite cardinal $\kappa<|W|$, any subsets of
$V$ meeting the respective copies in more than $\kappa$ labels
fail to have disjoint stars across them.

## Description

The [clopen stars](values/zero-dimensional.md) and isolated edges
give a [development](values/developable.md) and a
[point-countable basis](results/point-countable.md).
[Disjoint expansions](results/expansions.md) of closed discrete sets
and [metrizability](results/subspaces.md) of subspaces are governed
by the same cutoff test.

The [split coherent graph](../../spaces/moore-graph-split/index.md)
has a [stationary separation property](results/stationary.md)
even though its vertices cannot all be separated.
The [graph of branch tips](../../spaces/moore-graph-tips/index.md)
gives a perfectly normal example with unseparated vertices under
[Martin's axiom at $\aleph_1$](../../axioms/martins-axiom-aleph-one.md).
Under [square](../../axioms/square-omega-one.md) the
[walk graph](../../spaces/moore-graph-walks/index.md)
has metrizable subspaces of size at most $\aleph_1$ but lacks
[normality](values/not-normal.md).

The [recording construction](../../theorems/moore-graph-recording.md)
and [finite bipartite matrices](../../theorems/moore-graph-matrix.md)
relate reflection of collectionwise Hausdorffness to
[reflection of metrizability](../../theorems/moore-graph-first-reflection.md).
