---
name: Countable covers by functionally countable spaces
kind: general
concerns: {properties: [functionally-countable]}
status: lean
lean: TopologyByExample.FunctionallyCountable.of_images
---
## Statement

If $X$ is covered by countably many continuous images of [functionally countable](../properties/functionally-countable.md) spaces,
then $X$ is functionally countable. In particular a countable cover by
functionally countable subspaces suffices.

## Proof

Let $p_i\colon X_i\to X$ be the given maps. For continuous
$f\colon X\to\mathbb R$ we have $f[X]=\bigcup_i(f\circ p_i)[X_i]$,
a countable union of countable sets. For a cover by subspaces take
the inclusion maps. $\blacksquare$
