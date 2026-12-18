---
name: Spaces with finitely many opens have finitely generated total homology
kind: implication
hypotheses: [finitely-many-open-sets]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.FiniteOpens.fgHomology
---
## Statement

Every space with [finitely many open sets](../properties/finitely-many-open-sets.md)
has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

Induct on the number of open sets. Every proper open subspace has
fewer open sets, since its opens are open in the whole space and the
whole space is missing.

The empty space has zero homology. In a nonempty space choose a
maximal proper open set $U$ and a point $p$ outside it. If $p$ has
no proper open neighbourhood, it is a
[focal point](../properties/has-focal-point.md). The space is then
[contractible](has-focal-point-implies-contractible.md), hence
[acyclic](contractible-implies-acyclic.md), and
[the result follows](acyclic-implies-finitely-generated-homology.md).

Otherwise take a proper open neighbourhood $V$ of $p$. Maximality of
$U$ gives $U\cup V=X$. Apply the induction hypothesis to $U,V$ and
$U\cap V$ and use the [open union theorem](finite-generation-homology-open-union.md).
$\blacksquare$
