---
name: Point stabilizers of private extensions
kind: transfer
operator: private-extension
conditions: [arg1.nontrivial]
clauses:
  - [result.nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.PrivateExtension.stabilizer
lean_proof: TopologyByExample.PrivateExtension.stabilizer
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$ of a space $X$ with at least
two points has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Let $\pi\colon P(X)\to X$ be the projection. For $a\in X$ let $s_a$ exchange the two leaves of $a$ and fix every
other point. An open set containing $a$ contains both of its leaves, and leaves are isolated. Hence
$s_a$ maps open sets to open sets. It is its own inverse, so it is a homeomorphism.
Given $z\in P(X)$, choose $a\ne\pi(z)$. Then $s_a$ fixes $z$ and is not the identity. $\blacksquare$
