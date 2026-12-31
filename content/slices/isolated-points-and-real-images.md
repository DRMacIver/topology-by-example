---
name: Isolated points, clopen sets and real images
properties:
- basically-disconnected
- countably-many-clopen-sets
- countably-metacompact
- frechet-urysohn
- limit-point-compact
- locally-ccc
- locally-sigma-compact
- projectively-rothberger
- pseudocompact
- sigma-locally-finite-pi-base
- t-half
- dense-isolated-points
- sigma-locally-finite-network
- weakly-first-countable
- star-lindelof
- density-at-most-c
order: 25
sparse:
  witnesses: certificates/isolated-points-and-real-images/witnesses.json
---
Isolated points, clopen sets and continuous real images constrain one another.
In a [basically disconnected space](../properties/basically-disconnected.md),
the closure of a cozero set is clopen. A bound on the number of
clopen sets can therefore restrict real images. A network gives a
different kind of bound, since it must include every open singleton.

Among these sixteen properties **exactly 22,260 combinations occur**.
No single property forces any of the others, yet eighteen implications
with two or three hypotheses decide every case.

## Eighteen implications

### Real images and clopen sets

* A basically disconnected space with countably many clopen sets is
  projectively Rothberger. Indeed it is
  [functionally countable](../theorems/countable-clopens-basically-disconnected-imply-functionally-countable.md),
  hence [projectively γ](../theorems/functionally-countable-implies-projectively-gamma.md)
  and therefore [projectively Rothberger](../theorems/projectively-gamma-implies-projectively-rothberger.md).
* A projectively Rothberger space with countably many clopen sets is
  pseudocompact. Use [strong zero-dimensionality](../theorems/projectively-rothberger-implies-strongly-zero-dimensional.md)
  and the [clopen criterion](../theorems/countable-clopens-strongly-zero-dimensional-imply-pseudocompact.md).
* A basically disconnected, projectively Rothberger, pseudocompact
  space has countably many clopen sets. Pseudocompactness gives
  [projective σ-compactness](../theorems/pseudocompact-implies-projectively-sigma-compact.md),
  so the space is [functionally countable](../theorems/projectively-sigma-compact-projectively-rothberger-implies-functionally-countable.md).
  Now use the [zero-set F-space property](../theorems/basically-disconnected-implies-zero-set-f-space.md)
  to [bound the clopen sets](../theorems/pseudocompact-functionally-countable-zero-set-f-space-imply-countable-clopens.md).

The next two assertions give two implications apiece. In each,
assume basic disconnectedness and either the Fréchet–Urysohn property
or weak first countability. The zero-set F-space property gives an
[F-space](../theorems/zero-set-f-space-implies-f-space.md), and both the
[Fréchet–Urysohn property](../theorems/frechet-urysohn-implies-sequential.md)
and [weak first countability](../theorems/weakly-first-countable-implies-sequential.md)
give sequentiality.

* Pseudocompactness then gives countably many clopen sets. Sequential
  spaces are [pseudoradial](../theorems/sequential-implies-pseudoradial.md),
  so the components are [open](../theorems/pseudocompact-f-space-pseudoradial-open-components.md).
  Apply [pseudocompactness again](../theorems/pseudocompact-open-components-imply-countable-clopens.md).
* Star-Lindelöfness gives the projective Rothberger property.
  Sequentiality gives [$k_2$](../theorems/sequential-implies-k2-space.md),
  hence [$k_1$](../theorems/k2-space-implies-k1-space.md), and
  [countable tightness](../theorems/sequential-implies-countable-tightness.md).
  These give [open components](../theorems/f-space-k1-countable-tightness-open-components.md).
  Together with [strong zero-dimensionality](../theorems/basically-disconnected-implies-strongly-zero-dimensional.md)
  and star-Lindelöfness this gives
  [functional countability](../theorems/open-components-strongly-zero-dimensional-star-lindelof-imply-functionally-countable.md).

### Isolated points and local countability

* A space with dense isolated points and a σ-locally finite network
  has a [σ-locally finite π-base](../theorems/dense-isolated-points-sigma-locally-finite-network-imply-sigma-locally-finite-pi-base.md).
* Local σ-compactness together with either a σ-locally finite network
  or a σ-locally finite π-base gives the local countable chain
  condition. In fact, the space is
  [locally Lindelöf](../theorems/locally-sigma-compact-implies-locally-lindelof.md).
  In the network case it
  [locally has a countable network](../theorems/locally-lindelof-sigma-locally-finite-network-imply-locally-countable-network.md),
  so it is [locally separable](../theorems/locally-countable-network-implies-locally-separable.md).
  In the π-base case [local separability follows directly](../theorems/locally-lindelof-sigma-locally-finite-pi-base-imply-locally-separable.md).
  Either way it is [locally ccc](../theorems/locally-separable-implies-locally-ccc.md).

### Limit points and closed points

The last eight implications all assume limit point compactness
and $T_{1/2}$. These give
[countable compactness](../theorems/t-half-limit-point-compact-imply-countably-compact.md)
and [countable extent](../theorems/limit-point-compact-implies-countable-extent.md).

* Three conclusions need no further hypothesis. The space is
  [countably paracompact](../theorems/countably-compact-implies-countably-paracompact.md),
  hence [countably metacompact](../theorems/countably-paracompact-implies-countably-metacompact.md).
  It is [pseudocompact](../theorems/countably-compact-implies-pseudocompact.md).
  It is also [strongly star-Lindelöf](../theorems/t-half-countable-extent-imply-strongly-star-lindelof.md),
  hence [star-Lindelöf](../theorems/strongly-star-lindelof-implies-star-lindelof.md).
* A σ-locally finite π-base gives two more conclusions, density at
  most continuum and the local countable chain condition. There is a
  [countable π-base](../theorems/t-half-sigma-locally-finite-pi-base-countable-extent-imply-countable-pi-weight.md),
  so the space is [separable](../theorems/countable-pi-weight-implies-separable.md).
  This [bounds its density](../theorems/separable-implies-density-at-most-c.md)
  and gives the [countable chain condition](../theorems/separable-implies-countable-chain-condition.md),
  hence the [local condition](../theorems/countable-chain-condition-implies-locally-ccc.md).
* A σ-locally finite network gives the last three conclusions.
  There are [countably many clopen sets](../theorems/strongly-star-compact-sigma-locally-finite-network-imply-countable-clopens.md)
  by [strong star-compactness](../theorems/countably-compact-implies-strongly-star-compact.md).
  The [network can be taken countable](../theorems/t-half-countable-extent-sigma-locally-finite-network-imply-countable-network.md),
  so the [weight](../theorems/countable-network-implies-weight-at-most-c.md)
  and hence the [density](../theorems/weight-at-most-c-implies-density-at-most-c.md)
  are at most continuum. Finally, countable paracompactness gives
  [submetacompactness](../theorems/countably-paracompact-sigma-locally-finite-network-implies-submetacompact.md).
  The space is therefore [compact](../theorems/countably-compact-submetacompact-implies-compact.md),
  hence [σ-compact](../theorems/compact-implies-sigma-compact.md)
  and [locally σ-compact](../theorems/sigma-compact-implies-locally-sigma-compact.md).

## Examples and partial specifications

Each property holds on a [disjoint sum](../operators/sum.md) of two
spaces exactly when it holds on both. Thus a sum combines failures.
For each property, take the [inclusion-maximal sets omitting it](../theorems/maximal-sets-of-properties-omitting-one.md)
among the $22{,}260$ sets satisfying the implications. Across the
sixteen properties this gives $35$ distinct sets. Each occurs, as
does the full set, realised by
[one point](../spaces/one-point-space/index.md). These $36$ examples
generate all the possibilities by nonempty finite sums, and
[every such generating family](../theorems/necessary-examples-for-disjoint-sums.md)
must represent all $36$ sets.

For example, [capped trees](../spaces/capped-trees/index.md) fail just
three conditions here. They have no σ-locally finite π-base or
σ-locally finite network, and their
[density exceeds the continuum](../spaces/capped-trees/density-at-most-c.md).
The space of [branches and thin sets](../spaces/split-tree-traces/index.md)
fails basic disconnectedness, countability of the clopen sets and limit
point compactness. Their sum fails exactly these six properties.

To prescribe some properties and forbid others, start with the required
ones and keep adding forced conclusions until no more apply. If this
reaches a forbidden property there is no example. Otherwise the resulting
set itself occurs, so every other property on the list can fail at once.
If $C(A)$ is the set obtained from $A$, there are $2^{16-|C(A)|}$
choices of properties to forbid with $A$ required. Summing over $A$
gives $30{,}930{,}048$ realisable partial assignments out of $3^{16}$.

## The shortest list

Write each implication as a clause, negating each hypothesis and
taking the disjunction with the conclusion. Even allowing arbitrary
clauses on these properties, a description by simultaneous clauses
requires at least $18$ clauses and at least $64$ occurrences of
properties. The eight implications with two hypotheses and the ten
with three attain both bounds.

Here is a way to check the [lower bounds](../theorems/lower-bounds-for-clauses.md).
For each implication start with its hypotheses and close under the
other seventeen. Declare just the resulting properties true. In each
case the omitted conclusion is absent. Changing any one starting
hypothesis to false, with all other values left as they are, gives
an assignment satisfying all eighteen implications.
For any two distinct inadmissible sets $B$ and $D$ so obtained, one has
$C(B\cap D)\subseteq B\cup D$. Thus an admissible assignment agrees
with both wherever they agree, as required.
