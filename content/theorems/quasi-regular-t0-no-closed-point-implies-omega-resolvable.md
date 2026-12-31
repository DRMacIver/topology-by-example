---
name: Quasi-regular T₀ spaces without closed points are ω-resolvable
kind: implication
hypotheses: [t0, quasi-regular, ~has-closed-point]
conclusion: omega-resolvable
status: lean
lean: TopologyByExample.QuasiRegularSpace.omegaResolvable_of_noClosed
---
## Statement

Every [quasi-regular](../properties/quasi-regular.md)
[T₀](../properties/t0.md) space without
[closed points](../properties/has-closed-point.md) is
[ω-resolvable](../properties/omega-resolvable.md).

## Proof

Use the topology of lower sets from the
[proof of resolvability](quasi-regular-no-closed-point-implies-resolvable.md).
It has countable $\pi$-character, and each dense subset for this
topology is dense in the original one.

The original [specialisation preorder](../glossary/specialisation-preorder.md)
is a partial order by T₀. Each $x$ has a strictly smaller point because
$\overline{\{x\}}$ contains another point. A finite nonempty lower set
would have a minimal element, which is impossible. Thus every nonempty
open set in the lower set topology is infinite. The
[criterion at countable $\pi$-character](omega-resolvable-countable-pi-character-test.md)
gives a sequence of pairwise disjoint dense sets, as required. $\blacksquare$
