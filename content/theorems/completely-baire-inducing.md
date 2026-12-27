---
name: Complete Baireness and induced topologies
kind: general
concerns: {properties: [completely-baire]}
status: lean
lean: TopologyByExample.CompletelyBaire.inducing_iff
---
## Statement

Let $f:X\to Y$ be surjective and give $X$ the topology
induced by $f$. Then $X$ is [completely Baire](../properties/completely-baire.md) if and only if $Y$ is.

## Proof

The surjection is [continuous and open](completely-baire-open-images.md),
giving the implication from $X$ to $Y$. Conversely, every closed set
in $X$ is the inverse image of a closed set $F$ in $Y$. In this
inverse image all open sets are still preimages of open sets in $F$.
Thus Baireness of $F$ [gives Baireness of the inverse image](baire-continuous-surjection.md). $\blacksquare$
