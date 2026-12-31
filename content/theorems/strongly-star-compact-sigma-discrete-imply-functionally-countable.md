---
name: Strongly star-compact σ-discrete spaces are functionally countable
kind: implication
hypotheses: [strongly-star-compact, sigma-discrete]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.functionallyCountable_of_sigmaDiscrete
---
## Statement

Every [strongly star-compact](../properties/strongly-star-compact.md)
[σ-discrete](../properties/sigma-discrete.md) space is
[functionally countable](../properties/functionally-countable.md).

## Proof

Write $X=\bigcup_{n\in\mathbb N}D_n$ with each $D_n$ discrete, and
suppose $f:X\to\mathbb R$ is continuous with uncountable image.
Start with $F_0=X$. Given a closed $F_n$ with $f(F_n)$ uncountable,
choose a [closed subset $F_{n+1}$ of $F_n$ missing $D_n$](strongly-star-compact-avoiding-discrete.md)
with $f(F_{n+1})$ still uncountable.

The decreasing closed sets $F_n$ have
[a common point](strongly-star-compact-decreasing-closed-sets.md),
since all their images are infinite. This point lies outside every
$D_n$, contradicting the cover. $\blacksquare$
