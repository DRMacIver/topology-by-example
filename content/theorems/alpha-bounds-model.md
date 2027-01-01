---
name: 'A countable transitive model of the row bounds principle with continuum at most $\aleph_2$'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.model
---
## Statement

There is a countable transitive model $K$ of ZFC satisfying the
[row bounds principle](alpha-scheduled-bounds.md) and containing
an injection from its power set of $\omega$ into $\omega_2^K$.

## Proof

We force the principle over a model of
[CH](../axioms/ch.md) and count names for subsets of $\omega$.

*The ground model.* Start with a countable transitive model of ZFC,
for instance one of the [four models for category](four-universes-cichon-separation.md).
Its constructible universe, obtained by iterating definable subsets
through its ordinals and taking unions at limits, is transitive and
still countable externally. By the constructible universe theorem
it satisfies ZFC and [GCH](../axioms/gch.md). Use this as $M$ and put
$\kappa=\omega_2^M$.

*The lists and the generic.* In $M$ take the
[cofinally repeated lists](alpha-bounds-lists.md) with $b(j)=j$.
They give both list conditions and the
[closure property](alpha-bounds-closure.md). Choose a filter $G$
[generic](../glossary/forcing.md) for the comparison forcing $P(e)$
over $M$. Indeed, externally there are only countably many dense
sets in $M$. Extend a condition successively into each of these
sets and take the upward closure of the descending sequence.
The extension $K=M[G]$ is a transitive model of ZFC, countable
since each element is the value of a name in $M$.

For any function $H$ in the bound condition, a single test row
$i$ [agrees with](alpha-bounds-matches.md)
$H(n,\{e_i(j)\mid j<n\})$ at arbitrarily large arguments $n$. The [delays in that row](alpha-bounds-delays.md)
then give the required inequalities using upper bounds chosen
independently of $H$. Together with preservation of the list
conditions, this gives the [row bounds principle](alpha-bounds-principle.md)
in $K$.

*The continuum.* In $M$ the forcing has
[size at most $\aleph_2$](alpha-bounds-forcing.md) and the
[countable chain condition](alpha-bounds-ccc.md). For a name
of a subset of $\omega$ choose for each $n$ an antichain maximal
among antichains of conditions forcing membership of $n$, as in the
[graph argument](alpha-bounds-delays.md). Membership in the
extension is equivalent to meeting that antichain. These
sequences of countable antichains can be coded by countable
sequences from $\kappa$, using a spare symbol for empty antichains
and a bijection $\omega\times\omega\to\omega$. By the
[count of sequences under CH](alpha-bounds-lists.md), there are
at most $\aleph_2$ such codes in $M$.

A ground enumeration of the codes can be evaluated against $G$
in $K$. This gives every subset of $\omega$ in $K$, so assigning
the first index giving each subset yields the desired injection.
Here $\omega_2^K=\kappa$ by cardinal preservation. $\blacksquare$
