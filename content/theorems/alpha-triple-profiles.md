---
name: 'Prescribing the exact $\alpha$-profile and countably many triples at one point'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, countable, t2, almost-discrete, frechet-urysohn, strongly-frechet-urysohn]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Triple.realize_exact
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Choose a final segment $P$, possibly empty, of the list
$$
 \alpha_1,\quad \alpha_{1.5},\quad \alpha_2,\quad \alpha_3,\quad \alpha_4.
$$
Prescribe a sequence of [triples of row ideals](alpha-triple-tests.md)
$(B_i,H_i,T_i)$. Suppose each triple is nested and passes every
test for the properties in $P$.

There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space in which
arrays at the unique nonisolated point display all the prescribed
triples, with all rows mutually disjoint. Exactly the properties
in $P$ hold at this point and exactly those properties hold globally.
If $\alpha_4\in P$, the [countable power](../operators/countable-power.md)
is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

*Construction from the tests.* We add one column whose triple
passes exactly the tests in $P$. Write $U$ for the full ideal,
$F$ for the finite sets and $D$ for the sets outside a fixed
[free ultrafilter](../glossary/filter-and-ultrafilter.md).
Use the following choices.

| First property in $P$ | Extra triple |
| --- | --- |
| $\alpha_1$ | $(U,U,U)$ |
| $\alpha_{1.5}$ | $(D,U,U)$ |
| $\alpha_2$ | $(F,U,U)$ |
| $\alpha_3$ | $(F,D,U)$ |
| $\alpha_4$ | $(F,F,U)$ |
| None | $(F,F,F)$ |

The ideal $D$ is tall since at least one half of any partition
of an infinite set into two infinite sets belongs to $D$. In a
disjoint sequence of $D$-sets, the even and odd subunions are
disjoint, so one of them belongs to $D$. The ideal $F$ fails
the corresponding subunion test on the singletons and is not tall.
These facts verify the table.

Form the product of all columns, including the extra one, in each
of the three positions. By [preservation under products](alpha-triple-columns.md)
the resulting triple passes all the required tests. Take its
[optimal realisation](alpha-triple-realization.md). In the displayed
array keep just the rows indexed by one column. A set of indices
in that column is successful for any one of the three requirements
exactly when that same set, viewed in the whole index set, is
successful there. All other sections are empty, so this condition
means membership in the original ideal for the chosen column.

Thus every prescribed triple occurs and the extra column rules out
all unwanted properties. The other points are isolated, so the
local and global profiles coincide. When $\alpha_4\in P$, the
product hit ideal is tall and the realisation theorem gives the
stated property of the countable power. $\blacksquare$

## Necessity and a single triple

These hypotheses on the triples are necessary. In any space each
displayed triple is nested and passes the test for every property
holding at the point, by the [five tests](alpha-triple-tests.md).
This also gives the exact criterion for prescribing one triple
and the profile together, since we may repeat the triple throughout
the sequence. $\blacksquare$

[The same local criterion](alpha-scheduled-criterion.md) follows
from universal optimal realisation alone.
