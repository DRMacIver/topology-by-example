---
name: Ladder system spaces
parameters: 'sets $I,N$ and a sequence $s_i$ of distinct nodes in $N$ for each $i\in I$, with different sequences having almost disjoint ranges'
conditions:
  - id: uncountable-nodes
    statement: '$N$ is uncountable'
    lean: '¬Countable N'
  - id: uncountable-tips
    statement: '$I$ is uncountable'
    lean: '¬Countable I'
  - id: aleph-one
    statement: '$|I|=|N|=\aleph_1$'
    lean: '#I = ℵ₁ ∧ #N = ℵ₁'
    implies: [uncountable-tips, uncountable-nodes]
    implies_proof: 'by obtain ⟨hi, hn⟩ := TopologyByExample.LadderSystems.uncountable_of_aleph_one h_aleph_one; first | exact hi | exact hn'
  - id: aleph-two
    statement: '$|I|=|N|=\aleph_2$'
    lean: '#I = Cardinal.aleph 2 ∧ #N = Cardinal.aleph 2'
    implies: [uncountable-tips, uncountable-nodes]
    implies_proof: 'by obtain ⟨hi, hn⟩ := TopologyByExample.LadderSystems.uncountable_of_aleph_two h_aleph_two; first | exact hi | exact hn'
  - id: graded
    statement: 'a grading of the nodes tends to infinity on each ladder'
    lean: '(A.Graded)'
  - id: separated
    statement: 'the ladders admit pairwise disjoint tails'
    lean: '(A.Separated Set.univ)'
    implies: [graded]
    implies_proof: 'A.separated_graded h_separated'
  - id: unseparated
    statement: 'no simultaneous choice of tails is pairwise disjoint'
    lean: '¬A.Separated Set.univ'
  - id: small-cuts
    statement: 'any family of at most $\aleph_1$ ladders admits pairwise disjoint tails'
    lean: '(A.SmallCuts ℵ₁)'
  - id: screened
    statement: 'every countable set of tips can be screened from the rest'
    lean: '∀ B : Set I, B.Countable → A.Screens B'
  - id: ungraded
    statement: 'no grading of the nodes tends to infinity on each ladder'
    lean: '¬A.Graded'
    implies: [unseparated]
    implies_proof: 'mt A.separated_graded h_ungraded'
  - id: thin
    statement: 'every uncountable set of nodes contains an uncountable subset meeting each ladder only finitely often'
    lean: '(A.Thin)'
  - id: paired
    statement: 'some fixed-point-free involution of the nodes preserves each ladder as a set'
    lean: '(A.Paired)'
  - id: maximal
    statement: '$N$ is uncountable and every infinite set of nodes meets some ladder infinitely often'
    lean: '¬Countable N ∧ A.Maximal'
    implies: [uncountable-nodes, uncountable-tips, ungraded]
    implies_proof: 'by first | exact h_maximal.1 | exact h_maximal.2.uncountable h_maximal.1 | exact h_maximal.2.not_graded h_maximal.1'
lean:
  binders: '(I N : Type) (A : TopologyByExample.LadderSystems.Data I N)'
  space: TopologyByExample.LadderSystems.Data.Space A
  module: TopologyByExample.Spaces.LadderSystemExamples
forms:
  subject: a ladder system space
references:
  - source: fuchino-et-al-2010-reflection
    locator: 'Extended version, Proposition 1.5, p. 5, and Proposition 6.3, p. 27'
    note: 'The ordinal ladders there have isolated successor nodes. Here nodes may carry an extra label, and general almost disjoint sequences are allowed.'
---
## Definition

Let $I$ and $N$ be sets. For each $i\in I$ take an injection
$s_i:\mathbb N\to N$, called a *ladder*. Require that distinct
ladders have only finitely many nodes in common. Equivalently, for
$i\ne j$ some tail of $s_i$ misses the entire range of $s_j$.

The *ladder system space* $X$ is the disjoint union of a set of
*tips* $\{p_i:i\in I\}$ and a set of isolated *nodes* $N$.
The basic neighbourhoods of $p_i$ are
$$
U(i,k)=\{p_i\}\cup\{s_i(n):n\ge k\},\qquad k\in\mathbb N.
$$

A *cutoff* $f:I\to\mathbb N$ separates $B\subseteq I$ if
the sets $U(i,f(i))$ for $i\in B$ are pairwise disjoint.
It *screens* $B$ if $U(i,f(i))$ and $U(j,f(j))$ are disjoint
whenever $i\in B$ and $j\notin B$. A *grading* is a function
$r:N\to\mathbb N$ with $r(s_i(n))\to\infty$ for every $i$.

## Description

Each basic neighbourhood is [compact](results/compact.md) and
[clopen](values/zero-dimensional.md). The space is
[locally metrizable](values/locally-metrizable.md).
A [grading](results/development.md) gives a Moore space.
[Global metrizability](results/metric.md) requires a simultaneous
choice of disjoint tails. Screening all countable sets of tips
gives [pseudonormality](results/pseudonormality.md).

In the [ordinal construction](../../theorems/ladder-system-ordinals.md)
each tip is an ordinal of countable cofinality, approached from below
by its ladder. Stationarity [prevents metrizability](../../theorems/ladder-system-stationarity.md).
Under [square](../../axioms/square-omega-one.md) this yields a
[Moore space of size $\aleph_2$](../../spaces/ladder-system-square/index.md)
whose subspaces of size at most $\aleph_1$ all have point-countable
bases, though the space itself has none.

At the other extreme, [maximality](results/maximality.md) makes
every continuous real function bounded. On uncountably many nodes
it [precludes a grading](results/no-grading.md).
