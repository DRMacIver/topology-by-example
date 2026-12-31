---
name: Spaces with a compact open basis and local half-line charts are empty
kind: implication
hypotheses: [compact-open-basis, locally-half-line]
conclusion: empty-space-property
status: lean
lean: TopologyByExample.isEmpty_of_prespectral_of_locallyHalfLine
---
## Statement

Every space that [has a basis of compact open sets](../properties/compact-open-basis.md) and is [locally a Euclidean half-line](../properties/locally-half-line.md) is [empty](../properties/empty-space-property.md).

## Proof

Suppose for a contradiction that a point $x$ exists, and choose a homeomorphism $e$ from an open neighbourhood $U$ of $x$ onto an open subset of $[0, \infty)$. Since the compact open sets form a basis, there is a compact open set $K$ with $x \in K \subseteq U$. Then $e(K)$ is a nonempty subset of $[0, \infty)$ that is open in $[0, \infty)$ (since $e(U)$ is open) and compact, hence closed in the Hausdorff space $[0, \infty)$. Because $[0, \infty)$ is connected, $e(K) = [0, \infty)$, contradicting the non-compactness of $[0, \infty)$. $\blacksquare$
