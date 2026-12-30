---
name: Disjoint open families with Fσ union
kind: general
concerns: {properties: [weakly-lindelof, baire, countable-chain-condition]}
status: lean
lean: TopologyByExample.BaireWeakLindelof.countable_of_union
---
## Statement

In a [weakly Lindelöf](../properties/weakly-lindelof.md)
[Baire](../properties/baire.md) space, every disjoint family of
nonempty open sets with $F_\sigma$ union is countable. An
*$F_\sigma$ set* is a union of countably many closed sets.

## Proof

Let $\mathcal U$ be such a family and write
$S=\bigcup\mathcal U=\bigcup_n F_n$ with each $F_n$ closed.
For each $n$ take a countable subfamily of
$\mathcal U\cup\{X\setminus F_n\}$ with dense union.

The closed sets $F_n\cup(X\setminus S)$ cover $X$, so their interiors
have dense union by the Baire property. Each $U\in\mathcal U$ therefore
contains a nonempty open set lying in some $F_n$. This open set can
meet only $U$ in the $n$th cover. Thus $U$ was selected at stage $n$,
and the countably many selections together contain $\mathcal U$. $\blacksquare$
