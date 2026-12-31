---
name: 'Pseudoradial hereditarily paracompact spaces with countable fan tightness and a countable dispersion set are sequential'
kind: implication
hypotheses: [pseudoradial, hereditarily-paracompact, has-countable-dispersion-set, countable-fan-tightness]
conclusion: sequential
status: lean
lean: TopologyByExample.FanTightness.sequential_hp_dispersion
---
## Statement

A [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[pseudoradial](../properties/pseudoradial.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md) and
[a countable dispersion set](../properties/has-countable-dispersion-set.md)
is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed and $x\in\overline A$.
Choose a [countable subset](countable-fan-tightness-implies-countable-tightness.md)
$S\subseteq A$ with $x\in K=\overline S$.
Then $K$ is [hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md)
because it is separable and hereditarily paracompact.
It inherits pseudoradiality as a closed subspace, and it inherits
countable fan tightness. Intersecting a countable dispersion set
with $K$ gives one for $K$.

Thus $K$ is [sequential](irreducible-dispersion-sequential.md).
The sequentially closed set $A\cap K$ is closed in $K$ and contains
the dense set $S$, so $x\in A$. $\blacksquare$
