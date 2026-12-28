---
name: Strict Fréchet selection at $\aleph_1$ below the tower number
kind: implication
hypotheses: [cardinality-aleph-one, countably-compact, t2, countable-tightness]
conclusion: strictly-frechet-urysohn
axioms: ['~tower-number-aleph-one']
status: lean
lean: TopologyByExample.StrictlyFrechetUrysohn.of_aleph_one
---
## Statement

Suppose the [tower number](../axioms/tower-number-aleph-one.md)
exceeds $\aleph_1$. Every [countably compact](../properties/countably-compact.md)
[Hausdorff](../properties/t2.md) space of
[countable tightness](../properties/countable-tightness.md) and
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Every second-countable topology on this set is
[$\omega$-Lindelöf](second-countable-implies-omega-lindelof.md).
At cardinality $\aleph_1$ the hypothesis on the tower number gives
[the γ property](tower-number-above-aleph-one-small-omega-lindelof-implies-gamma-space.md)
for each such topology. The conclusion follows from the
[selection criterion](strict-frechet-second-countable-topologies.md). $\blacksquare$
