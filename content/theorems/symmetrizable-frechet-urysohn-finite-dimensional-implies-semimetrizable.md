---
name: 'Finite-dimensional symmetrizable Fréchet–Urysohn spaces are semimetrizable'
kind: implication
hypotheses: [symmetrizable, frechet-urysohn, finite-dimensional]
conclusion: semimetrizable
status: lean
lean: TopologyByExample.LineBridges.semi_of_dimension
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[symmetrizable](../properties/symmetrizable.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space is
[semimetrizable](../properties/semimetrizable.md).

## Proof

Symmetrizability gives [$T_1$](symmetrizable-implies-t1.md) and a
[decreasing weak base](symmetrizable-implies-weakly-first-countable.md)
of symmetric balls. Let $d$ bound the covering dimension.
If a ball at $x$ fails to be a neighbourhood, there is a sequence
outside it converging to $x$. Its range is infinite since finite
sets are closed. The [simultaneous limits lemma](weak-base-many-limits.md)
then gives an infinite subset converging to $d+2$ distinct points.

Cover the space by $d+2$ open sets, each obtained by deleting
all but one of these points. In any open shrinking each point
must remain in its corresponding set, so each set contains all
but finitely many points of the converging subset. Hence all
$d+2$ sets intersect, contradicting the dimension bound.

The balls are therefore neighbourhoods. Since they test openness,
they form symmetric neighbourhood bases. $\blacksquare$
