---
name: 'Symmetric balls in Fréchet–Urysohn spaces with finite limit sets'
kind: general
concerns:
  properties: [symmetrizable, frechet-urysohn, semimetrizable]
status: lean
lean: TopologyByExample.Develop.semi_of_finite_limits
---
## Statement

Suppose $X$ is [symmetrizable](../properties/symmetrizable.md)
and [Fréchet–Urysohn](../properties/frechet-urysohn.md).
If each infinite subset converges to only finitely many points, then
$X$ is [semimetrizable](../properties/semimetrizable.md).
Here a set converges to $x$ when every neighbourhood of $x$ contains
all but finitely many of its points.

## Proof

Fix decreasing symmetric balls $B_n(x)$ testing openness.
The space is [$T_1$](symmetrizable-implies-t1.md). If $B_k(x)$ is
not a neighbourhood of $x$, some sequence in its complement converges
to $x$. Its range is infinite, since finite sets are closed. This
range converges to $x$ and omits $x$, so the
[weak base test for finite limit sets](weak-indexed-finite-limits.md)
applied to the identity map says that it meets every $B_n(x)$.
This contradicts its choice.

Thus the balls are neighbourhoods. Since they refine all open
neighbourhoods of their centres, they form the required symmetric
neighbourhood bases. $\blacksquare$
