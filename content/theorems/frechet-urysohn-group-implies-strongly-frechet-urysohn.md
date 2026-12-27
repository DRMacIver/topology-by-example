---
name: Fréchet–Urysohn groups are strongly Fréchet–Urysohn
kind: implication
hypotheses: [frechet-urysohn, admits-topological-group-structure]
conclusion: strongly-frechet-urysohn
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.of_group
---
## Statement

Every [Fréchet–Urysohn](../properties/frechet-urysohn.md) space admitting
[a compatible group operation](../properties/admits-topological-group-structure.md)
is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

First suppose the group is Hausdorff. Its product with the real line
[is Fréchet–Urysohn](product-frechet-group-first-countable.md). The real line
is not Alexandrov, since the intersection of all neighbourhoods of $0$
is $\{0\}$, which is not open. Apply the
[product converse](product-frechet-urysohn-strong-or-alexandrov.md).

For a general topological group take its Kolmogorov quotient. This is the
Hausdorff topological group obtained by factoring out the closure of the
identity. The quotient map induces the original topology, so a section is
an embedding and the quotient is Fréchet–Urysohn. The Hausdorff case applies,
and [strong selection passes back](kolmogorov-quotient-strongly-frechet-urysohn.md)
to the original group. $\blacksquare$
