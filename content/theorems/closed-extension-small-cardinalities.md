---
name: Three and four points in a closed extension
kind: transfer
operator: closed-extension
clauses:
  - [arg1.subsingleton, result.at-least-three-points]
  - [~result.at-least-four-points, arg1.at-least-three-points]
  - [~arg1.at-least-three-points, result.at-least-four-points]
status: lean
lean: TopologyByExample.SmallCardinalities.extension
lean_proof: TopologyByExample.SmallCardinalities.extension (X := X)
---
## Statement

The [closed extension](../operators/closed-extension.md) of $X$ has
[at least three points](../properties/at-least-three-points.md) if $X$ has at least two.
It has [at least four points](../properties/at-least-four-points.md) if and only if
$X$ has at least three.

## Proof

The extension adds one point to $X$. Any two or three distinct points of $X$
together with the new point give three or four distinct points, respectively.
Conversely, among four distinct points of the extension at most one is new.
$\blacksquare$
