---
name: Removing a countable dense set obstructs the Menger property
kind: general
concerns: {properties: [completely-metrizable, has-isolated-point, menger, baire]}
status: lean
lean: TopologyByExample.CountablePunctures.not_menger
---
## Statement

Let $Y$ be a nonempty [completely metrizable](../properties/completely-metrizable.md)
space without [isolated points](../properties/has-isolated-point.md).
If $D\subseteq Y$ is countable and dense then $Y\setminus D$ is
[not Menger](../properties/menger.md).

## Proof

The complement of $D$ is a $G_\delta$ in $Y$, hence completely
metrizable and [Čech complete](completely-metrizable-implies-cech-complete.md).
If it were Menger it would be
[σ-compact](cech-complete-menger-implies-sigma-compact.md).
Its compact subsets are closed in $Y$, so $D$ would be a $G_\delta$ too.

The complement of each point is dense and open. By the
[Baire category theorem](completely-metrizable-implies-baire.md) the countable
intersection $Y\setminus D$ is dense. Thus $D$ and its complement
would be disjoint dense $G_\delta$ sets in a nonempty Baire space,
which is impossible. $\blacksquare$
