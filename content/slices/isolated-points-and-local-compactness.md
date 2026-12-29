---
name: Isolated points and local compactness
properties:
- basically-disconnected
- countably-many-clopen-sets
- frechet-urysohn
- limit-point-compact
- locally-ccc
- locally-sigma-compact
- projectively-rothberger
- sigma-locally-finite-pi-base
- dense-isolated-points
- sigma-locally-finite-network
- weakly-first-countable
- star-lindelof
- density-at-most-c
- core-compact
- sigma-discrete
order: 27
sparse:
  witnesses: certificates/isolated-points-and-local-compactness/witnesses.json
---
A [network](../properties/sigma-locally-finite-network.md) must contain
every isolated singleton. In a space with dense isolated points those
singletons already form a π-base. Compactness conditions let us extract
more information from a network, even at nonisolated points.

Of the $2^{15}$ combinations of these properties, **exactly 16,532
occur**. No property by itself forces any other on the list. Two of
them, limit point compactness and density at most the continuum, can
each be prescribed freely, even with the other fourteen fixed in any
realisable way.

## Twelve implications

### Networks

* With dense isolated points a σ-locally finite network gives a
  [σ-locally finite π-base](../theorems/dense-isolated-points-sigma-locally-finite-network-imply-sigma-locally-finite-pi-base.md).
  Retain just the isolated singletons.

* Either [local σ-compactness](../theorems/locally-sigma-compact-implies-locally-lindelof.md)
  or [core compactness](../theorems/core-compact-implies-locally-lindelof.md)
  gives a Lindelöf neighbourhood at each point. Either a σ-locally
  finite network or a σ-locally finite π-base then gives local ccc.
  These are four implications. In the first case there is locally a
  [countable network](../theorems/locally-lindelof-sigma-locally-finite-network-imply-locally-countable-network.md),
  hence [local separability](../theorems/locally-countable-network-implies-locally-separable.md).
  In the second case [local separability follows directly](../theorems/locally-lindelof-sigma-locally-finite-pi-base-imply-locally-separable.md).
  Finally a [separable neighbourhood is ccc](../theorems/locally-separable-implies-locally-ccc.md).

* A σ-discrete core-compact space with a σ-locally finite network is
  locally σ-compact. Indeed, its [local countable networks](../theorems/core-compact-sigma-locally-finite-network-imply-locally-countable-network.md)
  give [countable neighbourhoods](../theorems/sigma-discrete-locally-countable-network-imply-locally-countable.md),
  each [a countable union of compact sets](../theorems/locally-countable-implies-locally-sigma-compact.md).

* If in addition the space is weakly first countable, it is
  Fréchet–Urysohn. The network and core compactness give
  [countable tightness](../theorems/core-compact-sigma-locally-finite-network-implies-countable-tightness.md)
  and then [countable fan tightness](../theorems/core-compact-countable-tightness-fan.md).
  Weak first countability gives [sequentiality](../theorems/weakly-first-countable-implies-sequential.md)
  and hence the [$k_2$ property](../theorems/sequential-implies-k2-space.md).
  Together with local countability it gives
  [local countable $k$-networks](../theorems/locally-countable-weakly-first-countable-imply-locally-countable-k-network.md).
  These yield [local second countability](../theorems/k2-fan-tightness-local-k-network-imply-locally-second-countable.md),
  then [first countability](../theorems/locally-second-countable-implies-first-countable.md)
  and the [Fréchet–Urysohn property](../theorems/first-countable-implies-frechet-urysohn.md).

### Real images

Each of the five remaining implications gives the projective Rothberger
property in a basically disconnected space. In each case the real images
are countable, which gives the
[projective γ property](../theorems/functionally-countable-implies-projectively-gamma.md)
and hence the [projective Rothberger property](../theorems/projectively-gamma-implies-projectively-rothberger.md).

* It suffices to have [countably many clopen sets](../theorems/countable-clopens-basically-disconnected-imply-functionally-countable.md).

* In a star-Lindelöf space it suffices to be Fréchet–Urysohn or weakly
  first countable. For these two implications, basic disconnectedness
  gives a [zero-set F-space](../theorems/basically-disconnected-implies-zero-set-f-space.md),
  hence an [F-space](../theorems/zero-set-f-space-implies-f-space.md).
  A Fréchet–Urysohn space is [radial](../theorems/frechet-urysohn-implies-radial.md),
  hence [pseudoradial](../theorems/radial-implies-pseudoradial.md).
  A weakly first countable space is sequential and therefore also
  [pseudoradial](../theorems/sequential-implies-pseudoradial.md).
  Now apply the [real image theorem for pseudoradial F-spaces](../theorems/pseudoradial-f-space-star-lindelof-imply-functionally-countable.md).

* In a core-compact star-Lindelöf space it suffices either to have a
  σ-locally finite network or to be both locally σ-compact and
  σ-discrete. In the first case countable tightness makes the
  [components open](../theorems/core-compact-f-space-countable-tightness-imply-open-components.md).
  In the second case [the same conclusion holds](../theorems/core-compact-locally-sigma-compact-sigma-discrete-f-space-imply-open-components.md).
  For both implications, basic disconnectedness also gives
  [strong zero-dimensionality](../theorems/basically-disconnected-implies-strongly-zero-dimensional.md),
  so the [real images are countable](../theorems/open-components-strongly-zero-dimensional-star-lindelof-imply-functionally-countable.md).

## Examples and partial specifications

[The generic interval space](../spaces/generic-intervals/index.md)
is core-compact and σ-discrete, yet it has points with no σ-compact
neighbourhood. The [interval levels over ultrafilters](../spaces/rational-ultrafilter-levels/index.md)
show why local σ-compactness matters in the last implication. They give
a basically disconnected, core-compact, σ-discrete star-Lindelöf space
which is not projectively Rothberger.

Take the inclusion-maximal sets of properties satisfying the twelve
implications while omitting a specified property, and vary the omitted
property. There are $26$ different sets, all realised by examples.
Together with [one point](../spaces/one-point-space/index.md) they
[generate every possibility](../theorems/maximal-sets-of-properties-omitting-one.md),
since [disjoint sums](../operators/sum.md) intersect the sets of properties
held by their summands. Every generating family for nonempty finite sums
[must realise all $27$ sets of properties](../theorems/necessary-examples-for-disjoint-sums.md).

Given required properties $A$, close them under the twelve implications
to obtain $C(A)$. The specification is realisable exactly when $C(A)$
avoids every forbidden property. There are $2^{15-|C(A)|}$ choices of
forbidden properties for each $A$, giving $11{,}674{,}080$ realisable
partial specifications out of $3^{15}$.

## Minimum size of a description

The twelve clauses use $46$ literals. Neither number can be lowered
by allowing arbitrary clauses in a conjunction on these properties.
For each implication, close its hypotheses under the other eleven.
This gives twelve distinct inadmissible sets. Deleting any one of the
original hypotheses from the corresponding set makes it admissible,
giving $34$ deletions. For every one of the $66$ pairs $B,D$ of distinct
inadmissible sets so obtained, $C(B\cap D)\subseteq B\cup D$. Thus
[separate clauses are necessary](../theorems/lower-bounds-for-clauses.md).
Each needs the negative literals forced by the deletions and a positive
literal because the full set is admissible.
