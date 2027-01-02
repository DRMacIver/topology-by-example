---
name: 'An open finite-to-one retraction from the second $\alpha$-gap onto the first'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, compact, t2, separable, hereditarily-realcompact, finite-cantor-bendixson-rank, strongly-frechet-urysohn]
  operators: [one-point-compactification]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Labelled.second_onto_first
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There are two [compactified Ψ-spaces with Cantor labels](labelled-psi-compactification.md)
$K,L$ and a continuous, open, closed, finite-to-one surjection
$q:L\to K$ with a closed embedding $s:K\to L$ satisfying
$q\circ s=\mathrm{id}_K$. They have the following profiles.

| Space | $\alpha_1$ | $\alpha_{1.5}$ | $\alpha_2$ |
|---|---|---|---|
| $K$ | No | Yes | Yes |
| $L$ | No | No | Yes |

Moreover $s[K']=L'$ and $s[K'']=L''$. Thus the two spaces have
the same non-isolated points after identifying $K$ with its image.

## Proof

Take the [labelled first-gap family](alpha-1-5-labelled-psi.md)
for $K$ and [replace each isolated point $n$ by $n+1$ copies](alpha-1-5-weighted-psi.md)
for $L$. The formula there gives exactly the two profiles in the
table. A copy carries the original Cantor label. Since there are
only finitely many copies of each point, convergence along each
trace is preserved.

The projection $q$ is continuous, closed and finite-to-one.
The image of an open neighbourhood of a tip contains its entire
trace apart from finitely many points. To see openness at infinity,
let $U$ be open and contain infinity. Its omitted compact set is
covered by finitely many traces with their tips and finitely many
ground points. The images of these sets are compact in the punctured
space, so $q[U]$ contains a neighbourhood of infinity.

Choose one copy of each ground point and fix all tips and infinity.
The resulting section is a closed embedding. At a tip, its induced
trace is exactly the original trace. The omitted copies are isolated,
so its image in the punctured space is closed and the embedding
extends continuously to infinity. The derivative consists exactly
of the tips and infinity and the second derivative is just infinity,
as in the [common derivative construction](alpha-fixed-derivative.md).
$\blacksquare$

By the [labelling theorem](labelled-psi-compactification.md)
both spaces are compact Hausdorff, separable, hereditarily
realcompact and strongly Fréchet–Urysohn, and both have empty
third derivative.
