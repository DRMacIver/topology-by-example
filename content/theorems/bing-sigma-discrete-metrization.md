---
name: Bing’s sigma-discrete basis criterion
kind: general
status: lean
lean: TopologyByExample.metrizableSpace_iff_sigmaDiscreteBase
references:
  - {source: bing-1951-metrization, locator: "Theorem 3, pp. 178–179"}
---
## Statement

A [regular](../properties/regular.md) [T₀](../properties/t0.md) space is [metrizable](../properties/metrizable.md) if and only if it has a *$\sigma$-discrete base*, that is, a base which is a countable union of families discrete in the whole space.

## Proof

*From a $\sigma$-discrete base to metrizability.* Every discrete family is locally finite, so a $\sigma$-discrete base is in particular a $\sigma$-locally finite base. By the [Nagata–Smirnov metrization theorem](regular-t0-sigma-locally-finite-base-implies-metrizable.md), the space is metrizable.

*From metrizability to a $\sigma$-discrete base.* Let $d$ be a compatible metric on the space $X$. For each $n \in \mathbb{N}$, let $\mathcal{U}_n = \{B(x, 1/(n + 1)) : x \in X\}$ be the open cover by open balls of radius $1/(n + 1)$. For any $x \in X$ and open neighbourhood $U$ of $x$, choose $n$ so that $B(x, 2/(n + 1)) \subseteq U$; by the triangle inequality, every ball of radius $1/(n + 1)$ containing $x$ lies in $B(x, 2/(n + 1)) \subseteq U$, so the star of $x$ in $\mathcal{U}_n$ is contained in $U$. Thus $(\mathcal{U}_n)_{n \in \mathbb{N}}$ is a [development](development-discrete-closed-refinements.md).

Because every metrizable space is [paracompact](../properties/paracompact.md) and [Hausdorff](../properties/t2.md), it is [fully T₄](../properties/fully-t4.md) and hence [collectionwise normal](fully-t4-implies-collectionwise-normal.md). Applying the [development criterion for collectionwise-normal spaces](collectionwise-normal-development-sigma-discrete-base.md) gives a $\sigma$-discrete base. $\blacksquare$
