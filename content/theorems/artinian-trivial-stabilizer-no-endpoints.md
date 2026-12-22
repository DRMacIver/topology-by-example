---
name: A trivial stabilizer forces pseudonormality without isolated or closed points
kind: implication
hypotheses: [artinian, countably-compact, ~has-isolated-point, ~has-closed-point,
  ~nontrivial-point-stabilizers]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.PointStabilizers.pseudonormal
---
## Statement

A [countably compact](../properties/countably-compact.md)
[Artinian](../properties/artinian.md) space without isolated or closed
points is [pseudonormal](../properties/pseudonormal.md) if some point
has [trivial stabilizer](../properties/nontrivial-point-stabilizers.md).

## Proof

Let $p$ have trivial stabilizer. Then $p$ is
[generic](artinian-trivial-stabilizer-no-isolated-implies-generic.md),
and its complement is T₀ since a pair of indistinguishable points
there could be interchanged while fixing $p$.

If $x$ lies in a countable closed set $K$, the closure of $\{x\}$
is countably compact and Lindelöf, hence compact. If it missed $p$
it would be T₀, so would contain a
[closed point](compact-t0-nonempty-implies-has-closed-point.md),
necessarily closed in the ambient space. Thus $p\in K$. By
genericity $K$ is the whole space, so disjoint closed sets with
one countable always include the empty set. $\blacksquare$
