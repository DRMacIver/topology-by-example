---
name: Homeomorphism groups and weak bases on the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.weakly-first-countable, ~arg1.countable-homeomorphism-group, result.weakly-first-countable]
  - [~arg1.weakly-first-countable, ~arg1.abelian-homeomorphism-group, result.weakly-first-countable]
  - [~arg1.weakly-first-countable, ~arg1.torsion-homeomorphism-group, result.weakly-first-countable]
status: lean
lean: TopologyByExample.KolmogorovQuotient.weak_finite_clauses
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md)
and its homeomorphism group is
[countable](../properties/countable-homeomorphism-group.md),
[abelian](../properties/abelian-homeomorphism-group.md) or
[torsion](../properties/torsion-homeomorphism-group.md).
Then the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$ is weakly first countable.

## Proof

Every permutation of a fibre, extended by the identity elsewhere,
is a homeomorphism. Indeed, open sets are unions of fibres, so each
is its own inverse image.

Suppose some fibre were infinite. On three points in it we can take
two transpositions with exactly one point in common, which do not
commute. On a copy of $\mathbb Z$ in the fibre, translation by one
gives a homeomorphism of infinite order. Finally, choose countably
infinitely many disjoint pairs in the fibre. Swapping the pairs in
each chosen subfamily gives uncountably many homeomorphisms.
Thus each group hypothesis forces all fibres to be finite. Apply
the [finite-to-one quotient theorem](weak-first-countable-finite-quotient.md).
$\blacksquare$
