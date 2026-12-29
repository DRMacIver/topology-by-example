---
name: Compact neighbourhoods and separation
properties:
- basically-disconnected
- collectionwise-hausdorff
- core-compact
- countable-type
- locally-ccc
- projectively-rothberger
- pseudonormal
- sigma-discrete
- sigma-locally-finite-k-network
- sigma-locally-finite-pi-base
- strongly-star-compact
- weakly-locally-compact
- first-countable
- dense-isolated-points
- countably-many-clopen-sets
- t0
order: 26
sparse:
  witnesses: certificates/compact-neighbourhoods-and-separation/witnesses.json
---
How far is [pseudonormality](../properties/pseudonormal.md) from
[collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md)?
The first separates two disjoint closed sets when one is countable.
The second asks for pairwise disjoint neighbourhoods of the points
of an arbitrary closed discrete set. Compact neighbourhoods, networks
and clopen sets each provide ways to pass from the first condition
to the second.

Among these sixteen properties **exactly 17,596 combinations occur**.
No single property implies another on the list. Some implications
need five hypotheses, even when every other implication on the list
is available.

## Twenty-six implications

### Countable neighbourhood bases and networks

A σ-locally finite $k$-network is in particular a
[σ-locally finite network](../theorems/sigma-locally-finite-k-network-implies-sigma-locally-finite-network.md). It also detects countability
conditions by capturing compact sets in finite unions.

* Core compactness and a σ-locally finite $k$-network imply
  [first countability](../theorems/core-compact-sigma-locally-finite-k-network-implies-first-countable.md).
* First countability gives countable type in the presence of
  [σ-discreteness](../theorems/first-countable-sigma-discrete-imply-countable-type.md) or of a [σ-locally finite $k$-network](../theorems/first-countable-sigma-locally-finite-k-network-imply-countable-type.md).
* A σ-locally finite $k$-network gives a σ-locally finite π-base
  under [first countability](../theorems/first-countable-sigma-locally-finite-k-network-imply-sigma-locally-finite-pi-base.md), or when the
  [isolated points are dense](../theorems/dense-isolated-points-sigma-locally-finite-network-imply-sigma-locally-finite-pi-base.md).

Three more implications give the local countable chain condition.

* A σ-locally finite π-base suffices together with either core
  compactness or weak local compactness. Indeed,
  [core compactness](../theorems/core-compact-implies-locally-lindelof.md) gives local Lindelöfness, as does
  [weak local compactness](../theorems/weakly-locally-compact-implies-locally-sigma-compact.md) via [local σ-compactness](../theorems/locally-sigma-compact-implies-locally-lindelof.md).
  Now the [π-base gives local separability](../theorems/locally-lindelof-sigma-locally-finite-pi-base-imply-locally-separable.md), which
  [implies the local countable chain condition](../theorems/locally-separable-implies-locally-ccc.md).
* Weak local compactness together with a σ-locally finite
  $k$-network also suffices. Local Lindelöfness and the network
  give [countable networks in neighbourhoods](../theorems/locally-lindelof-sigma-locally-finite-network-imply-locally-countable-network.md), hence
  [local separability](../theorems/locally-countable-network-implies-locally-separable.md).

### Real images and clopen sets

A functionally countable space is [projectively γ](../theorems/functionally-countable-implies-projectively-gamma.md), hence
[projectively Rothberger](../theorems/projectively-gamma-implies-projectively-rothberger.md). This gives two implications.

* A basically disconnected space with countably many clopen sets
  is [functionally countable](../theorems/countable-clopens-basically-disconnected-imply-functionally-countable.md).
* So is a [strongly star-compact σ-discrete space](../theorems/strongly-star-compact-sigma-discrete-imply-functionally-countable.md).

Three implications give countably many clopen sets in a strongly
star-compact space.

* A [σ-locally finite network](../theorems/strongly-star-compact-sigma-locally-finite-network-imply-countable-clopens.md) suffices, in particular a
  σ-locally finite $k$-network.
* In a basically disconnected space, the projective Rothberger
  property suffices. Strong star-compactness gives
  [star-compactness](../theorems/strongly-star-compact-implies-star-compact.md) and hence [pseudocompactness](../theorems/star-compact-implies-pseudocompact.md).
  This gives [projective σ-compactness](../theorems/pseudocompact-implies-projectively-sigma-compact.md), which combines with
  the projective Rothberger property to give
  [functional countability](../theorems/projectively-sigma-compact-projectively-rothberger-implies-functionally-countable.md). Basic disconnectedness makes the
  space an [F-space in the zero-set sense](../theorems/basically-disconnected-implies-zero-set-f-space.md), so the
  [clopen counting theorem](../theorems/pseudocompact-functionally-countable-zero-set-f-space-imply-countable-clopens.md) applies.
* In a basically disconnected space, first countability also
  suffices. A first countable space is [Fréchet–Urysohn](../theorems/first-countable-implies-frechet-urysohn.md),
  hence [radial](../theorems/frechet-urysohn-implies-radial.md) and [pseudoradial](../theorems/radial-implies-pseudoradial.md). Our zero-set
  condition implies the [F-space property](../theorems/zero-set-f-space-implies-f-space.md). Strong
  star-compactness gives [strong star-Lindelöfness](../theorems/strongly-star-compact-implies-strongly-star-lindelof.md), hence
  [star-Lindelöfness](../theorems/strongly-star-lindelof-implies-star-lindelof.md). Together these conditions give
  [functional countability](../theorems/pseudoradial-f-space-star-lindelof-imply-functionally-countable.md), so the same counting argument
  applies.

### Separating closed discrete sets

The remaining thirteen implications all assume pseudonormality
and conclude collectionwise Hausdorffness.

* Strong star-compactness suffices. Indeed, star-compactness now
  gives [limit point compactness](../theorems/pseudonormal-star-compact-imply-limit-point-compact.md), hence
  [countable extent](../theorems/limit-point-compact-implies-countable-extent.md). Thus every closed discrete set is
  countable and [can be separated](../theorems/pseudonormal-countable-extent-implies-collectionwise-hausdorff.md).
* A σ-locally finite $k$-network suffices with either countable
  type or weak local compactness. For the first case, countable
  type gives [pointwise countable type](../theorems/countable-type-implies-pointwise-countable-type.md). Use the separation
  theorems for [pointwise countable type](../theorems/pseudonormal-pointwise-countable-type-sigma-locally-finite-k-network-imply-collectionwise-hausdorff.md) and
  [weak local compactness](../theorems/pseudonormal-weakly-locally-compact-sigma-locally-finite-k-network-imply-collectionwise-hausdorff.md), respectively.

For the last ten implications assume in addition **either core
compactness or weak local compactness**. Each of the following
five sufficient conditions thus gives two implications.

* σ-discreteness and basic disconnectedness. Use the F-space
  property and the separation theorem for
  [core-compact](../theorems/core-compact-pseudonormal-sigma-discrete-f-space-imply-collectionwise-hausdorff.md) or [weakly locally compact](../theorems/weakly-locally-compact-pseudonormal-sigma-discrete-f-space-imply-collectionwise-hausdorff.md) spaces.
* σ-discreteness and countably many clopen sets. In both the
  [core-compact](../theorems/core-compact-pseudonormal-sigma-discrete-countable-clopens-imply-limit-point-compact.md) and the [weakly locally compact](../theorems/weakly-locally-compact-pseudonormal-sigma-discrete-countable-clopens-imply-limit-point-compact.md) case,
  these assumptions give limit point compactness.
* $T_0$, basic disconnectedness and the projective Rothberger
  property. Apply the result for closed points in projectively
  Rothberger F-spaces with [core compactness](../theorems/core-compact-closed-points-projectively-rothberger-imply-collectionwise-hausdorff.md) or
  [weak local compactness](../theorems/weakly-locally-compact-closed-points-projectively-rothberger-imply-collectionwise-hausdorff.md).
* $T_0$, basic disconnectedness and first countability.
  A Fréchet–Urysohn space is [sequential](../theorems/frechet-urysohn-implies-sequential.md), hence
  [countably tight](../theorems/sequential-implies-countable-tightness.md). In a countably tight F-space the
  components are open under [core compactness](../theorems/core-compact-f-space-countable-tightness-imply-open-components.md) or the
  [$k_1$ property](../theorems/f-space-k1-countable-tightness-open-components.md), which [weak local compactness gives](../theorems/weakly-locally-compact-implies-k1-space.md).
  Basic disconnectedness gives [strong zero-dimensionality](../theorems/basically-disconnected-implies-strongly-zero-dimensional.md).
  Thus closed points can be separated in the
  [core-compact](../theorems/core-compact-closed-points-open-components-imply-collectionwise-hausdorff.md) and [weakly locally compact](../theorems/weakly-locally-compact-closed-points-open-components-imply-collectionwise-hausdorff.md) cases.
* $T_0$, the projective Rothberger property and countably many
  clopen sets. Projective Rothbergerness gives
  [strong zero-dimensionality](../theorems/projectively-rothberger-implies-strongly-zero-dimensional.md), so counting clopen sets gives
  [pseudocompactness](../theorems/countable-clopens-strongly-zero-dimensional-imply-pseudocompact.md). The space is then limit point compact
  in both the [core-compact](../theorems/core-compact-pseudonormal-pseudocompact-limit-point.md) and the
  [weakly locally compact](../theorems/weakly-locally-compact-pseudonormal-pseudocompact-limit-point.md) case.

## Examples and partial specifications

Two spaces illustrate the need for the hypotheses concerning
closed points. The [open subspace of $\beta\mathbb N$ given by
Luzin traces](../spaces/luzin-ultrafilters/index.md) is basically
disconnected. It fails both first countability and the projective
Rothberger property. The space of [isolated leaves on joined
lines](../spaces/height-leaves/index.md) is first countable and has
only two clopen sets. It fails basic disconnectedness and the
projective Rothberger property. Both spaces are locally compact,
$T_0$ and pseudonormal, and both fail collectionwise Hausdorffness.

To see why the implications suffice, consider the sets of properties
satisfying them. For each property take the inclusion-maximal such
sets omitting it. This gives $31$ distinct sets, all realised. Add
[one point](../spaces/one-point-space/index.md) for the full set.
Each property on the list holds on a [disjoint sum](../operators/sum.md)
of two spaces exactly when it holds on both. Thus
[these examples generate every possibility](../theorems/maximal-sets-of-properties-omitting-one.md)
by nonempty finite sums. Every generating family of this kind
[must represent all $32$ sets](../theorems/necessary-examples-for-disjoint-sums.md).

For a partial specification, let $A$ be the set of required properties.
Keep adding conclusions until the set stops growing, obtaining $C(A)$.
Exactly when this set misses every forbidden property, the specification
can be realised. Indeed $C(A)$ itself occurs. There are
$2^{16-|C(A)|}$ possible sets of forbidden properties for this $A$.
Summing gives $28{,}028{,}736$ realisable specifications out of $3^{16}$.

## Minimum size of a description

An implication with $k$ hypotheses is a clause with $k+1$ literals.
The list above has twelve implications with two hypotheses, four with
three, four with four and six with five. It uses $26$ clauses and
$108$ literals. Both numbers are minimal even among conjunctions of
arbitrary clauses on these properties.

For the [clause bounds](../theorems/lower-bounds-for-clauses.md),
omit each implication in turn and close its hypotheses under the
other $25$. Each resulting set $B$ lacks the omitted conclusion,
but deleting any one of the starting hypotheses from $B$ gives an
admissible set. There are $82$ such deletions to check. For every
one of the $325$ pairs of distinct sets $B,D$ thus obtained before
deletion, $C(B\cap D)\subseteq B\cup D$. Thus no valid clause can
exclude two of the sets, and the deletions force the corresponding
negative literals. Each clause excluding one of these sets also
needs a positive literal, since the full set is admissible.
