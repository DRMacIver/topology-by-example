---
name: Hausdorff images of compact scattered spaces
kind: general
concerns: {properties: [compact, scattered, t2]}
status: lean
lean: TopologyByExample.ScatteredSpace.of_continuous_surjective
---
## Statement

Every [Hausdorff](../properties/t2.md) continuous image of a
[compact](../properties/compact.md) [scattered](../properties/scattered.md)
space is scattered.

## Proof

Let $f\colon X\to Y$ be such a surjection. Given a nonempty subset
$S\subseteq Y$, choose a minimal closed $K\subseteq X$ with
$S\subseteq f(K)$. This is possible by Zorn's lemma. For a decreasing
chain take the intersection, which still meets the fibre of each
$y\in S$ by compactness and closedness of that fibre.

Take a point $x$ isolated in $K$. Then $K\setminus\{x\}$ is closed
in $X$, so its image is compact and hence closed in $Y$. By minimality
the complement of that image meets $S$. Its only possible point in $S$
is $f(x)$, which is therefore isolated in $S$. $\blacksquare$
