# Sizes of families of open sets

The literature questions TBE-OP-0033 and TBE-OP-0254 ask about the
number of open sets. The exact value there uses the cardinality of the
collection. In the cardinal calculus we also take the maximum with ℵ₀.
The [open set count](../../../lean/TopologyByExample/Cardinals/OpenSetCount.lean)
agrees with the raw value on infinite $T_0$ spaces. Results for special
classes of spaces need not apply to the spaces in either question.

## Arguments

* The whole topology is a base. The family of network members inside
  each open set recovers that open set by union. In a T₀ space distinct
  singleton closures give distinct open complements. In a discrete space
  all subsets are open.
* Open sets restrict along inducing maps, with every open subset in the
  domain arising as a restriction. Continuous surjections give injective
  inverse image maps. This gives transfer in both directions for induced
  surjections. Open sets of a sum are pairs of open sets. A nonempty
  factor embeds as a slice. In products code the sections of an open set
  by the basic rectangles it contains.
* A discrete subset of size κ gives at least 2^κ open sets by restriction.
  Thus a space with only countably many open sets has no infinite discrete
  subspace. Unique sequential limits then force finiteness by the
  discrete-subspace theorem. Noetherian spaces have no infinite discrete
  subspace since each subspace is compact. Having no infinite discrete
  subspace passes to subspaces, images and finite sums.
* Count clopen sets and regular open sets as well. The clopens of a
  compact space are finite unions of basic sets. Regular open sets are
  determined by their traces on a dense set. A semiregular space has
  a base of regular open sets, and a quasi-regular space has a π-base
  of them. Infinitely many members in a complete Boolean algebra allow
  a countably infinite disjoint family of nonzero members and hence
  continuum many distinct joins.
* For an infinite Hausdorff space whose network weight is attained by
  a discrete subset, the bounds on the number of open sets coincide.
  In particular its number of open sets is unchanged by raising it to
  the countable power.

## Disjoint elements in a Boolean algebra

Start at the top of an infinite Boolean algebra. Whenever the interval
below $x$ is infinite, choose $0 < y < x$. At least one of the two
intervals below $y$ and $x \wedge \neg y$ is infinite. Indeed, an element
below $x$ is the join of its parts in those intervals. Repeating the
choice gives a strictly decreasing sequence. The successive differences
are pairwise disjoint and nonzero. In a complete algebra, a subfamily
is recovered from its join by testing which differences lie below it.
This yields an injection from the power set of the natural numbers.

The [Boolean algebra argument](../../../lean/TopologyByExample/Cardinals/BooleanAntichains.lean)
gives the [continuum lower bound](../../../lean/TopologyByExample/Cardinals/TwoPowerBounds.lean)
for regular open sets. The [cellular family proof](../../../lean/TopologyByExample/Theorems/RegularOpenFiniteness.lean)
also identifies the spaces for which there are only finitely many.
The [power calculation](../../../lean/TopologyByExample/Cardinals/OpenSetPowers.lean)
uses the open sets traced on a discrete subspace.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
