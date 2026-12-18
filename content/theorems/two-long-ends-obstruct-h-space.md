---
name: Two long ends obstruct an H-space structure
kind: general
concerns:
  properties: [linearly-orderable, path-connected, h-space]
status: lean
lean: TopologyByExample.LongLineMultiplication.obstruction
---
## Statement

Let $L$ be a conditionally complete linear order without endpoints,
with its order topology. Suppose $L$ is
[path connected](../properties/path-connected.md) and every countable
subset is bounded above and below. Then $L$ admits no
[H-space structure](../properties/h-space.md).

## Proof

Suppose $\mu$ is an H-space multiplication. Every translation on either
side is homotopic to the identity. Indeed, moving the fixed argument along
a path to the unit gives a homotopy to translation by the unit.

Fix $a<b$ and start with any pair $(x_0,y_0)$. By
[unboundedness on final segments](unbounded-on-long-final-segments.md),
choose $x_{n+1}\ge x_n$ with $\mu(x_{n+1},y_n)\ge b$. Apply the same
result with the order reversed to find $y_{n+1}\le y_n$ with
$\mu(x_{n+1},y_{n+1})\le a$.

Both coordinate sequences converge by boundedness and conditional
completeness. Hence the two sequences of pairs have the same limit.
By continuity its image is both at least $b$ and at most $a$,
a contradiction. $\blacksquare$
