---
name: A nonseparable compactum with small images of its deleted square
kind: general
concerns:
  properties: [compact, t2, separable, metrizable, countable-chain-condition, frechet-urysohn, gdelta-diagonal]
status: lean
lean: TopologyByExample.DeletedSquare.example_space
references:
- source: qagt-v41n2-p75-tkachuk
  locator: Problems 75–77, p. 120
---
## Statement

There is a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space $X$ failing
[separability](../properties/separable.md),
[metrizability](../properties/metrizable.md), the
[countable chain condition](../properties/countable-chain-condition.md)
and the [Fréchet–Urysohn property](../properties/frechet-urysohn.md)
such that every continuous map from
$\{(x,y)\in X^2:x\ne y\}$ to a Hausdorff space with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) has countable range.

## Proof

Choose by Zorn's lemma a maximal almost disjoint family of countably
infinite subsets of the real line subject to the following requirement.
For each real $r$, every member has only finitely many points below
$r$ or only finitely many above it. The union of a chain remains
admissible. Every infinite set contains a strictly monotone sequence,
whose range satisfies the requirement. Thus every infinite set meets
some member infinitely, by maximality.

Given an uncountable [matching](deleted-square-almost-disjoint.md)
of distinct reals, some rational
separates the two entries of infinitely many pairs. Pass to infinitely
many with the same orientation. Find a member containing infinitely
many of their first coordinates. Among those pairs find a second
member containing infinitely many of their second coordinates. The
two members are distinct by the cut requirement.

The [compactified family](deleted-square-almost-disjoint.md) therefore
has the required image property. The isolated reals witness failure
of the countable chain condition and belong to every dense set.
Thus the space is nonseparable and by compactness nonmetrizable.
The final point belongs to the closure of the reals, yet no sequence
of reals converges to it. Such a sequence would have infinite range,
so would meet a block infinitely often, although it must eventually
leave that block. $\blacksquare$
