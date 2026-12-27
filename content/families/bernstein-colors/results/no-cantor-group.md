---
name: 'A crowded Baire CDH group without a Cantor copy'
order: 37
axioms: [ch]
status: lean
lean: TopologyByExample.BernsteinGroup.counterexample
references:
  - source: agostini-medini-zdomskyy-2025-cdh-groups
    locator: '§1, p. 1 and §4, Conjecture 4.2, p. 5'
    note: 'The hypotheses and conjecture for which the subgroup gives a counterexample under CH.'
---
## Statement

Assume [CH](../../../axioms/ch.md). There is a Bernstein additive
subgroup of $\mathbb R$ which is separable, metrizable, crowded,
Baire and [countable dense homogeneous](../../../properties/countable-dense-homogeneous.md),
yet contains no copy of Cantor space. Here dense sets are matched by
homeomorphisms of the underlying space, with no requirement that
the maps preserve addition.

## Proof

Take the [subgroup with analytic matches](analytic-group.md).
Its group operations are continuous by restriction from $\mathbb R$,
and it inherits separability and metrizability as a subspace of a
second countable metric space. It is [crowded](../values/has-isolated-point.md)
and [Baire](../values/baire.md). The analytic matches give
[countable dense homogeneity](../values/countable-dense-homogeneous.md).
The Bernstein property [excludes every Cantor copy](no-cantor.md). $\blacksquare$
