---
name: A neighbourhood criterion for σ-connectedness in normal spaces
kind: general
concerns:
  properties: [normal, connected, locally-connected, sigma-connected, core-compact, weakly-locally-compact]
status: lean
lean: TopologyByExample.NormalClosedPartitions.local_test
---
## Statement

Let $X$ be [normal](../properties/normal.md),
[connected](../properties/connected.md) and
[locally connected](../properties/locally-connected.md).
Suppose each point has an open neighbourhood $V$ such that every open
cover of $X$ has a finite subfamily covering $V$. Then $X$ is
[σ-connected](../properties/sigma-connected.md).

## Proof

Given a countable closed partition $(F_n)$, take a
[continuous map separating its pieces](normal-countable-closed-partition-image.md)
and write $Y$ for its metrizable image. The closures of the images of
the pieces form a disjoint closed cover of $Y$.

Fix $x$ and a neighbourhood $V$ as in the hypothesis. The component $U$
of $x$ in $V$ is open by local connectedness. Every open cover of $Y$
has a finite subfamily covering the image of $U$, as is seen by pulling
the cover back to $X$. The closure of that image is compact. Indeed,
given an open cover of $Y$, refine it by open sets whose closures lie in
members of the cover, using regularity. Finitely many of the smaller sets
cover the image of $U$, so the corresponding original sets cover its
closure. Covers of the closure can first be extended to covers of $Y$
by adding its open complement.

This compact closure is connected, so
[Sierpiński's theorem](sierpinski-theorem.md) makes it meet only one
member of the disjoint closed cover. Thus $U$ lies in a single $F_n$.
Each $F_n$ is open as well as closed, and connectedness finishes the proof. $\blacksquare$
