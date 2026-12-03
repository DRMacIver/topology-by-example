---
name: Subcontinua of dendrites
kind: general
status: lean
lean: TopologyByExample.DendriteSpace.subcontinuum
references:
- source: nadler-continuum-theory
  locator: 10.5–10.6, pp. 167–168
---
## Statement

Every nonempty compact connected subset of a [dendrite](dendrite-hereditary-unicoherence.md) is a dendrite.

## Proof

Let $K$ be a nonempty compact connected subset of a dendrite $X$. Then $K$ is metrizable as a subspace of the metrizable space $X$. By the [hereditary-unicoherence characterisation of dendrites](dendrite-hereditary-unicoherence.md), $X$ is hereditarily unicoherent, so every compact connected subset of $X$ is [locally connected](hereditarily-unicoherent-subcontinua-locally-connected.md); in particular, $K$ is locally connected. Any simple closed curve in $K$ would also be a simple closed curve in $X$, so $K$ contains none. Hence $K$ is a dendrite. $\blacksquare$
