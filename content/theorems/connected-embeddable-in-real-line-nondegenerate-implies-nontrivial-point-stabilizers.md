---
name: 'Nondegenerate connected subspaces of the real line have nontrivial point stabilizers'
kind: implication
hypotheses: [connected, embeddable-in-real-line, nondegenerate]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.RealInterval.nontrivialPointStabilizers
---
## Statement

A [connected](../properties/connected.md) space that has [at least two points](../properties/nondegenerate.md) and is [embeddable in the real line](../properties/embeddable-in-real-line.md) has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

A connected subset of $\mathbb R$ contains every real number between two of its points. So we may assume that the
space is a convex set $J \subseteq \mathbb R$ with at least two points. Let $x \in J$. Choose $y \in J$ with
$y \neq x$, and let $u < v$ be the two points $x$ and $y$ in increasing order. Then $[u, v] \subseteq J$. Define
$g : \mathbb R \to \mathbb R$ by

$$g(t) = t + \tfrac12 \max(0, \min(t - u, v - t)).$$

The function $g$ is continuous. The second summand is Lipschitz with constant $\tfrac12$, so $g$ is strictly
increasing. It is the identity outside $(u, v)$, so it maps $[u, v]$ onto itself and is a homeomorphism of
$\mathbb R$ with $g(J) = J$. It fixes $x \in \{u, v\}$ and moves the midpoint of $[u, v]$. So the restriction of $g$ to
$J$ is a homeomorphism that fixes $x$ and is not the identity. $\blacksquare$
