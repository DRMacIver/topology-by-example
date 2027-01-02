---
name: 'All global spectra of infinite-intersection timing rules'
kind: general
concerns:
  properties: [alpha-3, alpha-4, t2]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Timing.global_iff
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
For each proper ideal $J$ on $\mathbb N$ containing the finite sets,
let $Q_J$ require, at every point $x$ and for each array of
[rows](alpha-timing-katetov.md) converging to $x$, a single set
converging to $x$ that meets each row of a $J$-positive subarray
infinitely. Equivalently, require
the [static choice principle](alpha-timing-infinite.md)
$S_{(J\otimes\mathrm{Fin})^+}$ at every point.

A family of such ideals is precisely the set of $J$ for which
$Q_J$ holds on some fixed nonempty [Hausdorff](../properties/t2.md)
[$\alpha_4$](../properties/alpha-4.md) space if and only if it
is downward closed in the [Katětov order](alpha-timing-katetov.md).

## Proof

*Downward closure.* This follows by
[preservation of reductions](alpha-timing-fubini-order.md)
and reindexing.

*Realisation.* Take a downward closed family $\mathcal F$.
For every ideal $I$ outside $\mathcal F$, take the space
from the [least ideal theorem](alpha-timing-universal.md). Its rule
$Q_J$ holds exactly when $I\not\le_K J$. Indeed this says that every
map on $\mathbb N$ sends some $J$-positive set to a member of $I$.

Take the topological sum of these spaces. A row converging to a point
of the sum lies in that point's summand except for finitely many
terms. Thus $Q_J$ holds on the sum precisely when it holds on every
summand. The same argument, first deleting the exceptions, gives
$\alpha_4$. The sum remains Hausdorff.

If $J\in\mathcal F$, downward closure ensures $I\not\le_K J$ for
each summand. If $J\notin\mathcal F$, the summand with $I=J$
excludes $Q_J$. If there are no excluded ideals, take a one-point
space. $\blacksquare$

## Arbitrary conjunctions

An arbitrary conjunction of principles $Q_{J_a}$ implies $Q_I$ on
every space if and only if $I\le_K J_a$ for some $a$. A single
reduction suffices by downward closure, which applies to the
spectrum on any space. If there is no such reduction, the single
countable model for $I$ used above satisfies every premise and
fails $Q_I$. This includes the empty conjunction. $\blacksquare$
