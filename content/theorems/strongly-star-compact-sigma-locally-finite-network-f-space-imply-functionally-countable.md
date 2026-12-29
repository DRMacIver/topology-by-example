---
name: Strongly star-compact F-spaces with σ-locally finite networks
kind: implication
hypotheses: [strongly-star-compact, sigma-locally-finite-network, f-space]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.functionallyCountable
---
## Statement

Every [strongly star-compact](../properties/strongly-star-compact.md)
[F-space](../properties/f-space.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [functionally countable](../properties/functionally-countable.md).

## Proof

Let $f:X\to\mathbb R$ be continuous and write a network $\mathcal N$
as a countable union of locally finite families. Within each family
there are [only finitely many distinct images](strongly-star-compact-locally-finite-images.md)
under $f$. Thus the sets $f(N)$ for $N\in\mathcal N$ form a countable
family.

At any $x$ choose an open neighbourhood on which $f$ has
[a minimum or maximum at $x$](f-space-real-local-extrema.md).
There is an $N\in\mathcal N$ containing $x$ inside that neighbourhood.
Thus $f(x)$ is the least or greatest element of one of the countably
many images. Each contributes at most two values. $\blacksquare$
