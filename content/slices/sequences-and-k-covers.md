---
name: Sequences and compact covers
properties:
- alpha-2
- alpha-3
- alpha-4
- markov-k-rothberger
- strategically-k-menger
- strategically-k-rothberger
- hemicompact
- cardinality-at-most-2-to-c
- density-at-most-c
- baire
- dim-at-most-one
- finite-dimensional
- countable-dimensional
- weakly-infinite-dimensional
- f-space
- zero-set-f-space
- cozero-complemented
- locally-connected
- open-components
- strongly-zero-dimensional
order: 21
sparse:
  witnesses: certificates/sequences-and-k-covers/witnesses.json
---
A sequence of choices from $k$-covers must catch each compact set
inside a single chosen open set. On the
[finite words over the Fortissimo space](../spaces/fortissimo-words/index.md)
the second player can do this with one choice per turn, even though
a countable family of compact sets cannot cover the space.
On the [finite words over the integer levels](../spaces/integer-level-words/index.md)
finitely many choices per turn suffice, but one need not suffice.

Separation of cozero sets brings covering dimension into the picture.
In the [ultrafilter tracks over the interval](../spaces/interval-tracks/index.md),
disjoint cozero sets have disjoint closures but need not lie in
disjoint zero sets. In the
[remainder of the half-strip](../spaces/interval-cylinder-remainder/index.md)
both separation properties hold, yet the dimension is two.
Taking [remainders over cubes $I^n$ for $n\ge 0$](../theorems/half-cylinder-dimension-exact.md)
gives every positive finite dimension.

Exactly $20{,}736$ combinations of the twenty properties occur.
Each property holds on a [disjoint sum](../operators/sum.md) of
two spaces exactly when it holds on both summands. This lets a
single example combine failures of several properties while
retaining the properties shared by its summands.
