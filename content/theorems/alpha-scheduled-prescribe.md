---
name: 'Prescribing a final segment of the $\alpha$-properties along with all the arrays'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.Triple.UniversalOptimal.prescribe
---
## Statement

Assume [universal optimal realisation](alpha-scheduled-realization.md).
Let $P$ be a final segment, possibly empty, of the list
$$
 \alpha_1,\quad \alpha_{1.5},\quad \alpha_2,\quad \alpha_3,\quad \alpha_4 .
$$
For each $i\in\mathbb N$ prescribe a nested triple of
[ideals](transversal-single-ideal.md) $B_i\subseteq H_i\subseteq T_i$
on $\mathbb N$ containing the finite sets, allowing full ideals.
Suppose every triple passes the [tests](alpha-triple-tests.md)
for all the properties in $P$.

There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space whose
unique nonisolated point $x$ displays all these triples on arrays
$(s_{i,n})_{n\in\mathbb N}$. Rows with different index pairs
$(i,n)$ are disjoint. Of the five properties, exactly those in
$P$ hold at $x$ and exactly those in $P$ hold globally.

## Proof

*Choosing one additional triple.* Let $U=\mathcal P(\mathbb N)$,
let $F$ consist of the finite sets and let $D$ consist of the
sets outside a fixed [free ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$. The ultrafilter laws make $D$ a proper ideal
containing $F$. As in the [choice of a triple for each final segment](alpha-triple-profiles.md),
take the following additional triple.

| First property in $P$ | Additional triple |
| --- | --- |
| $\alpha_1$ | $(U,U,U)$ |
| $\alpha_{1.5}$ | $(D,U,U)$ |
| $\alpha_2$ | $(F,U,U)$ |
| $\alpha_3$ | $(F,D,U)$ |
| $\alpha_4$ | $(F,F,U)$ |
| None | $(F,F,F)$ |

These choices pass precisely the tests for $P$. Indeed, $D$ is
tall since of two disjoint infinite halves of an infinite set
at least one lies outside the ultrafilter. In a disjoint sequence
of members of $D$ the even and odd subunions are disjoint, so
at least one belongs to $D$. The ideal $F$ fails that subunion
test on the singletons and fails tallness. For $U$ all the tests
on a single ideal hold, and when the hit ideal is $U$ one can
use $\mathbb N$ to meet every infinite set infinitely. These
facts give the entries by the five tests.

*Displaying the triples.* Put the additional triple first and
shift the given sequence by one place. Apply the
[simultaneous display theorem](alpha-scheduled-together.md).
The properties at $x$ are exactly those passing the tests on
every triple. This includes $P$ by the assumptions and excludes
every other property on the list by the first triple. Keeping
the other arrays gives the required displays and preserves all
disjointness.

Every other point is isolated, so no countably infinite set
converges to it. All five properties therefore hold at those
points, giving the claimed global list. $\blacksquare$
