---
name: 'Closed discrete sets inside open sets'
order: 40
status: lean
lean: TopologyByExample.ThinDeletion.local_extent
when: [polish, crowded]
---
## Statement

For a crowded Polish space $X$, every nonempty open set of $X_\kappa$
contains a set of size $\min(\lambda,\mathfrak c)$ that is closed
and discrete in $X_\kappa$.

## Proof

Take a nonempty [ordinary open piece](density.md) $V$ inside the given
set. It is Polish and uncountable by the Baire theorem. In $V$ choose
a [nowhere dense Cantor copy](cantor.md). It is nowhere dense in $X$,
so any $\min(\lambda,\mathfrak c)$ of its points form a
[closed discrete set](closed-discrete.md) in the refinement. $\blacksquare$
