---
name: Finiteness of the clopen algebra from finiteness of the clopen image
kind: general
concerns: {properties: [pseudocompact, functionally-countable, zero-set-f-space, countably-many-clopen-sets]}
status: lean
lean: TopologyByExample.FunctionallyCountable.finite_clopens_of_zeroSetF
---
## Statement

Every [pseudocompact](../properties/pseudocompact.md),
[functionally countable](../properties/functionally-countable.md)
[F-space in the zero-set sense](../properties/zero-set-f-space.md)
has only finitely many clopen sets.

## Proof

Map $X$ continuously onto its
[clopen image](pointwise-function-space-clopen-image.md) $Q(X)$ by
recording membership in all clopen sets. The image is Hausdorff and
zero-dimensional, hence [completely regular](zero-dimensional-implies-completely-regular.md).
As a Tychonoff image of $X$ it is
[finite](pseudocompact-functionally-countable-zero-set-f-space-finite-images.md).
Every clopen set of $X$ is the inverse image of the subset of $Q(X)$
on which its coordinate is $1$. There are only finitely many subsets
to choose from. $\blacksquare$
