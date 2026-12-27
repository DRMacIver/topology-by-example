---
name: '$\gamma\mathbb N$-spaces'
parameters: 'a strictly increasing sequence $C=(C_i)_{i<\omega_1}$ of infinite subsets of $\mathbb N$ modulo finite sets'
conditions:
  - id: realisable
    statement: 'the chain is realised by a tower of least length'
    lean: 'C.Realisable'
  - id: hitting
    statement: 'every infinite subset of $\mathbb N$ meets some $C_i$ infinitely often'
    lean: 'C.Hits'
    implies: [realisable]
    implies_proof: 'C.realise_of_hits h_hitting'
  - id: missing
    statement: 'some infinite subset of $\mathbb N$ meets each $C_i$ only finitely often'
    lean: '¬C.Hits'
  - id: unseparated
    statement: 'some two families of intervals with disjoint unions have no separator'
    lean: '¬C.Splits'
  - id: normal-successors
    statement: 'the successor subspace is normal'
    lean: 'NormalSpace C.increments.Space'
  - id: separated
    statement: 'each pair of interval families with disjoint unions has a separator'
    lean: 'C.Splits'
    implies: [normal-successors]
    implies_proof: 'C.normal_of_splits h_separated'
  - id: bad-successors
    statement: 'the successor subspace is not normal'
    lean: '¬NormalSpace C.increments.Space'
    implies: [unseparated]
    implies_proof: 'C.not_splits h_bad_successors'
lean:
  binders: '(C : TopologyByExample.GammaTowers.Chain)'
  space: TopologyByExample.GammaTowers.Chain.Space C
  module: TopologyByExample.Spaces.GammaTowerWitnesses
forms:
  subject: 'a $\gamma\mathbb N$-space'
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Nyikos, On first countable, countably compact spaces III, ch. 8, §2, pp. 133–134, Notation 2.1 and Example 2.2'
    note: 'The construction by an increasing sequence and the description of all such extensions of the integers.'
---
## Definition

A *$\gamma\mathbb N$-space* is a locally compact Hausdorff space with
a countably infinite dense set of isolated points whose complement
is homeomorphic to the [countable ordinals](../../spaces/omega-one/index.md).
Use disjoint copies of $\mathbb N$ and $\omega_1$ for these two sets.

Take a *chain* $C=(C_i)_{i<\omega_1}$ of infinite subsets of
$\mathbb N$ such that for $i<j$, $C_i\setminus C_j$ is finite
and $C_j\setminus C_i$ is infinite. Use the intervals $[0,i]$
and $(j,i]$ for $j<i$, with *traces*
$$
 A([0,i])=C_i,\qquad A((j,i])=C_i\setminus C_j.
$$
In $X(C)$ the integers are isolated and an ordinal $i$ has
basic neighbourhoods
$$
 I\cup\{n\in A(I):n\ge k\},
$$
where $I$ is any of these intervals ending at $i$ and
$k\in\mathbb N$. Call the subspace consisting of all the integers
and all the successor ordinals the *successor subspace*.
Its relevant traces are the *increments*
$E_i=C_{i+1}\setminus C_i$.

The chain is *hitting* if each infinite subset of $\mathbb N$
meets some $C_i$ in an infinite set. It is *realisable* if some
[tower](../../axioms/tower-number-aleph-one.md) $T$ of least
length satisfies $C_i=\mathbb N\setminus T_{i+1}$ for every
$i<\omega_1$. A *separator* for two families of intervals is
a set of integers almost containing every trace from the first
family and meeting each trace from the second in a finite set.

## Description

The [traces](results/traces.md) give an
[ordinal trace extension](../ordinal-trace-extensions/index.md).
Every $\gamma\mathbb N$-space has such a
[presentation by a chain](../../theorems/gamma-tower-reconstruction.md).
[Countable compactness](results/countably-compact.md) is equivalent
to hitting. An [extension criterion](results/realisable.md)
determines which chains can occur in the
[initial Franklin–Rajagopalan space](../../spaces/franklin-rajagopalan-initial/index.md)
as the tower varies.

These spaces are [ultranormal](values/ultranormal.md) and
[hereditarily pseudonormal](results/pseudonormality.md).
[Complete normality](results/separation.md) requires a separator
whenever the two unions of intervals are disjoint. Even testing
only singleton successor intervals gives a substantial restriction.
Under precisely the [uncountable $Q$-set hypothesis](../../axioms/uncountable-q-set.md),
there is a space passing this restricted test and
[failing the full test](../../theorems/gamma-tower-successor-gap.md).
Under [two consistent hypotheses](../../theorems/gamma-tower-initial-cases.md)
giving $2^{\aleph_1}=\mathfrak c$, existence of a completely
normal example realised by a least tower has opposite answers.
