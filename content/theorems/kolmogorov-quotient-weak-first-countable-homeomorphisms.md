---
name: Weak first countability on the Kolmogorov quotient under restrictions on homeomorphisms
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.weakly-first-countable, ~arg1.abelian-homeomorphism-group, result.weakly-first-countable]
  - [~arg1.weakly-first-countable, ~arg1.torsion-homeomorphism-group, result.weakly-first-countable]
  - [~arg1.weakly-first-countable, ~arg1.countable-homeomorphism-group, result.weakly-first-countable]
status: lean
lean: TopologyByExample.WeakLimits.quotient_groups
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md)
and its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md),
[torsion](../properties/torsion-homeomorphism-group.md) or
[countable](../properties/countable-homeomorphism-group.md).
Then the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$ is weakly first countable.

## Proof

Every permutation within one fibre extends by the identity to a
homeomorphism of $X$, since open sets are unions of fibres. An infinite
fibre would admit noncommuting transpositions, a shift on a subset
indexed by the integers, and uncountably many permutations obtained
by independently swapping disjoint pairs. Thus each of the three
hypotheses ensures that all fibres are finite.

Now apply the [finite-to-one quotient theorem](weak-first-countable-finite-quotient.md).
$\blacksquare$
