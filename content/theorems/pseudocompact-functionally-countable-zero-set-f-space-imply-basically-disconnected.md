---
name: Basic disconnectedness from finite real images
kind: implication
hypotheses: [pseudocompact, functionally-countable, zero-set-f-space]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.FunctionallyCountable.basicallyDisconnected_of_zeroSetF
---
## Statement

Every [pseudocompact](../properties/pseudocompact.md),
[functionally countable](../properties/functionally-countable.md)
[F-space in the zero-set sense](../properties/zero-set-f-space.md)
is [basically disconnected](../properties/basically-disconnected.md).

## Proof

Let $U=\{x:f(x)\ne 0\}$ for a continuous $f:X\to\mathbb R$.
The [image of $f$ is finite](pseudocompact-functionally-countable-zero-set-f-space-finite-images.md),
so $f[X]\setminus\{0\}$ is closed in $\mathbb R$. Its inverse image
$U$ is therefore closed as well as open. Thus $\overline U=U$ is open.
$\blacksquare$
