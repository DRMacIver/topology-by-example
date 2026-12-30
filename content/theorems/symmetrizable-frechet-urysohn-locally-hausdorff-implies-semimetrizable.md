---
name: 'Locally Hausdorff symmetrizable Fréchet–Urysohn spaces are semimetrizable'
kind: implication
hypotheses: [symmetrizable, frechet-urysohn, locally-hausdorff]
conclusion: semimetrizable
status: lean
lean: TopologyByExample.LineBridges.semi_of_local
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md)
[symmetrizable](../properties/symmetrizable.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space is
[semimetrizable](../properties/semimetrizable.md).

## Proof

Choose a symmetric distance testing openness. Its balls $B_n(x)$
of radii $1/(n+1)$ form a
[decreasing weak base](symmetrizable-implies-weakly-first-countable.md).
The [local Hausdorff argument for weak bases](weakly-first-countable-locally-hausdorff-implies-alpha-1.md)
shows that every $B_n(x)$ contains all but finitely many points of
any infinite set converging to $x$.

If $B_n(x)$ were not a neighbourhood of $x$, its complement would
contain a sequence converging to $x$. The range would be infinite
since finite sets are closed, contradicting the preceding conclusion.
Thus the balls are neighbourhoods. Every neighbourhood contains
one of them by the test for openness, giving the required symmetric
neighbourhood bases. $\blacksquare$
