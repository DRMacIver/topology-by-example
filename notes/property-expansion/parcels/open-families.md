# Sizes of families of open sets

The literature questions TBE-OP-0033 and TBE-OP-0254 ask about the
number of open sets. The exact value there uses the cardinality of the
collection. In the cardinal calculus we also take the maximum with ℵ₀.
Prove the connection to the raw value. Do not extrapolate results for
special classes of spaces to either question.

## Proof plan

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

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
