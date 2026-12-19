---
name: Four bounds forcing closed cozero sets in compactly coherent F-spaces
kind: general
concerns:
  properties: [f-space, k1-space, cardinality-less-than-2-to-c, countable-tightness, countable-spread, completely-normal]
status: lean
lean: TopologyByExample.FSpace.closed_of_kOne
---
## Statement

In an [F-space](../properties/f-space.md) that is a
[$k_1$-space](../properties/k1-space.md), every cozero set is closed if
the space has [cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md),
has [countable tightness](../properties/countable-tightness.md),
has [countable spread](../properties/countable-spread.md) or is
[completely normal](../properties/completely-normal.md).

## Proof

If a cozero set fails to be closed, its trace on some compact subspace
fails to be closed. Apply the [compact surjection argument](f-space-cozero-compact-surjection.md)
to the inclusion. There is a continuous surjection $q$ from a compact
subspace $S$ onto $\beta\mathbb N$. It is closed since its target is
Hausdorff. Each of the four hypotheses passes to $S$ and gives a
contradiction.

* The target has [cardinality $2^{\mathfrak c}$](../spaces/stone-cech-naturals/results/cardinality.md),
  so $S$ has at least that cardinality.
* If $S$ has countable tightness, so does the target. For $y\in\overline A$,
  the closed set $q[\overline{q^{-1}(A)}]$ contains $y$. Choose a
  preimage of $y$ in $\overline{q^{-1}(A)}$, witness its closure membership
  by a countable subset of $q^{-1}(A)$ and take images. But
  [$\beta\mathbb N$ lacks countable tightness](contains-beta-nat-implies-not-countable-tightness.md).
* Choosing one preimage per point of an
  [uncountable discrete subspace](../spaces/stone-cech-naturals/results/discrete-subspace-continuum.md)
  of the target gives an uncountable discrete subspace of $S$.
* Complete normality also passes to the target. Pull back two separated
  sets and enclose their separated preimages in disjoint open sets.
  For each of these open sets the points whose entire fibre lies inside
  it form an open set, by closedness of $q$. These two open sets
  separate the original sets, contradicting the
  [failure of complete normality](contains-beta-nat-implies-not-completely-normal.md)
  in $\beta\mathbb N$. $\blacksquare$
