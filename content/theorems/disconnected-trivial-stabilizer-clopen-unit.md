---
name: A homotopy unit away from a point with trivial stabilizer
kind: implication
hypotheses: [compact, alexandrov, collectionwise-hausdorff, ~connected, ~nontrivial-point-stabilizers]
conclusion: h-space
status: lean
lean: TopologyByExample.PointStabilizers.unit_of_disconnected
---
## Statement

Let $X$ be a [disconnected](../properties/connected.md)
[compact](../properties/compact.md) [Alexandrov](../properties/alexandrov.md)
space that is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
If some point has [trivial stabilizer](../properties/nontrivial-point-stabilizers.md),
then $X$ admits an [H-space structure](../properties/h-space.md).

## Proof

Take a nonempty clopen set $U$ missing a point $p$ with trivial stabilizer.
No two distinct points of $U$ are indistinguishable, since interchanging
them would give a nonidentity homeomorphism fixing $p$. Hence each point
of $U$ has a compact T₀ closure and specializes to a closed point in $U$.
This closed point is unique. Indeed, two distinct closed points form
a closed discrete set, so they admit disjoint neighbourhoods.

It follows that the least open neighbourhoods of the closed points in $U$
partition $U$. Each is clopen in $X$, and its centre is a focal point
of the neighbourhood. Apply the
[clopen focal point criterion](clopen-focal-point-implies-h-space.md).
$\blacksquare$
