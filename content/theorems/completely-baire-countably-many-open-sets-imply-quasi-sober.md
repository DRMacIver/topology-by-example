---
name: Completely Baire spaces with countably many open sets are quasi-sober
kind: implication
hypotheses: [completely-baire, countably-many-open-sets]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.CompletelyBaire.quasiSober
---
## Statement

Every [completely Baire](../properties/completely-baire.md) space
with [countably many open sets](../properties/countably-many-open-sets.md)
is [quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be a nonempty irreducible closed subset. The nonempty
relatively open sets in $F$ are all dense in $F$, and there are only
countably many of them. Since $F$ is Baire their intersection is
dense in $F$. Any point in the intersection is generic for $F$,
since every neighbourhood of every point of $F$ contains it and
$F$ is closed.
$\blacksquare$
