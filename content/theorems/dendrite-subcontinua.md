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

Every nonempty compact connected subset of a
[dendrite](dendrite-hereditary-unicoherence.md) is a dendrite.

## Proof

Let $K$ be such a subset of a dendrite $X$. It is nonempty, compact,
connected and metrizable. By the
[hereditary-unicoherence characterization](dendrite-hereditary-unicoherence.md),
$X$ is hereditarily unicoherent. Its compact connected subsets are
[locally connected](hereditarily-unicoherent-subcontinua-locally-connected.md),
so $K$ is locally connected. A simple closed curve in $K$ would also be
one in $X$. Hence $K$ is a dendrite. $\blacksquare$
