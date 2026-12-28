---
name: A locally orderable almost P-space contains no Cantor set
kind: implication
hypotheses: [almost-p-space, locally-orderable]
conclusion: ~contains-cantor-set
status: lean
lean: TopologyByExample.AlmostPSpace.not_containsCantor_of_localOrder
---
## Statement

A [locally orderable](../properties/locally-orderable.md)
[almost P-space](../properties/almost-p-space.md) contains no
[Cantor set](../properties/contains-cantor-set.md).

## Proof

Let $S$ be a second countable subspace. Around each point of $S$ take
an orderable neighbourhood $U$ in the ambient space. The interior
of $U$ is a [GO-space](../properties/go-space.md) since it is a
subspace of a linearly ordered space. It is also an
[almost P-space](open-subspace-almost-p-space.md).

By the [countability theorem for GO-spaces](almost-p-go-space-implies-no-cantor.md),
$S\cap\operatorname{int}U$ is countable. Thus the countable members
of a fixed countable base for $S$ cover $S$, making $S$ countable.
The Cantor set is second countable and uncountable. $\blacksquare$
