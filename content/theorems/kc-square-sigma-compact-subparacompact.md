---
name: A σ-compact space with a KC square is subparacompact
kind: implication
hypotheses: [kc-square, sigma-compact]
conclusion: subparacompact
status: lean
lean: TopologyByExample.subparacompact_of_kcSquare_of_sigmaCompact
---
## Statement

A [σ-compact](../properties/sigma-compact.md) space with a
[KC square](../properties/kc-square.md) is
[subparacompact](../properties/subparacompact.md).

## Proof

Write $X$ as a countable union of compact sets $K_n$. Each $K_n$ has
compact diagonal image in $X\times X$, so that image is closed. Its
inverse image under the diagonal map is $K_n$, which is therefore
closed in $X$. Restricting to $K_n\times K_n$ also shows that $K_n$
is Hausdorff.

Each $K_n$ is now compact Hausdorff, hence normal and paracompact,
so [subparacompact](normal-paracompact-implies-subparacompact.md).
The [countable closed union theorem](subparacompact-closed-unions.md)
gives the result. $\blacksquare$
