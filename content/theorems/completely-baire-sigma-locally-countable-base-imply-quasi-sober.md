---
name: Completely Baire spaces with a σ-locally countable base are quasi-sober
kind: implication
hypotheses: [completely-baire, sigma-locally-countable-base]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.CompletelyBaire.quasiSober_of_sigmaLocallyCountable
---
## Statement

Every [completely Baire](../properties/completely-baire.md) space
with a [σ-locally countable base](../properties/sigma-locally-countable-base.md)
is [quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be an irreducible closed set and fix $p\in F$.
Write the base as a countable union of locally countable families.
For each family there is an open neighbourhood of $p$ meeting
only countably many members of the family. Every member meeting
$F$ meets this neighbourhood by irreducibility.

Thus only countably many basic open sets meet $F$. Their traces
are dense open in $F$ and have a common point $x$ since $F$ is Baire.
Every neighbourhood of every point of $F$ contains $x$, giving
$\overline{\{x\}}=F$. $\blacksquare$
