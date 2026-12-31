---
name: 'A Cantor set from a converging injection in a nonarchimedean $k$-Menger group'
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, k-menger, has-nontrivial-convergent-sequence, contains-cantor-set]
status: lean
lean: TopologyByExample.Alpha.CompactTails.cantor
---
## Statement

Suppose a [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
is [$k$-Menger](../properties/k-menger.md) and has a neighbourhood
base of open subgroups at the identity. If it has an
[injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
it [contains a Cantor set](../properties/contains-cantor-set.md).

## Proof

Translate the sequence to converge to the identity.
By the [compact tail theorem](nonarchimedean-k-menger-compact-tail.md),
some tail lies in a compact subgroup $H$, which is therefore infinite.
If $H$ were countable, the Baire category theorem applied to its closed
singletons would give an isolated point. Translation would make $H$
discrete, impossible for an infinite compact group. Hence $H$ is
uncountable.

The [compact group theorem](compact-t2-topological-group-implies-dyadic.md)
makes $H$ dyadic. An [uncountable dyadic compactum](uncountable-dyadic-contains-cantor-set.md)
contains a Cantor set. $\blacksquare$

Consequently, in the absence of a Cantor set, the group
[satisfies $\alpha_1$](not-has-nontrivial-convergent-sequence-implies-alpha-1.md).
