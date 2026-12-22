# Next source-space batch

Scope: complete existing book-property basis; do not introduce additional π-Base properties.
The inventory was checked on 203 canonical spaces. It lists 42 unimported concrete π-Base
spaces and eleven generic book constructions already represented by families/operators.
Source values remain predictions until proved.

## First parcel: continuum cube

Selected source: π-Base S000103; Steen–Seebach second edition Example 105, pp. 125–126.
The exact carrier is `unitInterval → unitInterval`, with the product topology. No countable
power or lexicographic substitution is involved.

Verified source identification: both source descriptions specify all functions I→I with
pointwise convergence. The book proves failure of sequential compactness by a coordinate
chosen against a subsequence, and failure of complete normality through a copy of the
continuum power of the countable discrete space. The pinned π-Base proof alternatively
uses a copy of the Sorgenfrey plane. These are alternative proof plans, not imported facts.

Formal infrastructure already verified in the canonical library:
- Arbitrary products of globally and locally injectively path connected spaces are locally injectively path connected
  (ConvexLocalArcs); arbitrary products preserve injective path connectedness.
- Unit interval cardinality is continuum; basic product cardinal arithmetic is available.
- Ultrafilters on naturals are not sequentially compact (StoneCechNaturals).
- The Sorgenfrey plane is completely regular and not normal.
Mathlib contains separability of C(I,I) in the compact-open topology.

Proof stages to implement and check:
1. Exact carrier, compactness, Hausdorffness, arc/local injective path connectedness, cardinality 2^c.
2. Separability: continuous maps I→I are dense in the full pointwise function space by
   finite interpolation; evaluation from the separable continuous-map space has dense range.
3. Non-sequential compactness: either direct alternating-coordinate diagonal proof or a
   closed embedded copy of ultrafilters on naturals, indexed by subsets of naturals.
4. Not completely normal: embed the Sorgenfrey plane using continuum many separating
   unit-interval-valued continuous functions, or prove nonnormality of the embedded
   continuum power of the countable discrete space. This is the largest remaining obstacle.

A complete cube row unlocks S000104/book106 (ω1×cube) and S000173 (long ray×cube).
Those products still need independently proved normality and separation behaviour; their
source predictions must not be inferred just from the positive factor properties.

## Following candidates

- S000101/book103, continuum power of the countable discrete space: exact carrier and
  cardinality straightforward; nonnormality and separability require substantial reusable
  product theory. Relevant to the cube's complete-normality obstruction.
- S000222, power indexed by a set of size2^c: same product techniques, but not separable;
  cardinality is2^(2^c), so the last book cardinal bound is false. Distinct witness required.
- S000142, Erdős space: exact rational-coordinate subspace of real ℓ². Metrizability,
  second countability and total disconnectedness are tractable; not zero dimensional is
  the central dimension argument, and must be proved before a full row can be claimed.
- S000132/book136, Duncan's space: strictly increasing sequences of positive integers
  possessing asymptotic density, with prefix metric plus absolute density difference.
  A mere Baire-space subspace loses the density term. The source's dimension/completeness
  properties need their own proofs; not an immediate countable-product instance.
- S000147/S000148, CH Luzin sets: distinct special/generic choices must be respected.
  Construct a genuinely CH-dependent subset satisfying the relevant selection property;
  do not use an arbitrary uncountable real subset with the same predicted row.


## Continuum-cube implementation update

The selected space now has a staged complete 57-property main row from eight direct facts.
Compactness, Hausdorffness, arc/local injective path connectedness, cardinality 2^c, separability, and
non-sequential compactness have compiled in Wip/ContinuumCube. The last obstruction uses
an explicit embedding instead of a general weight theorem: send a Sorgenfrey point x to
the function a↦1 if a≤x and 0 otherwise. Clopen rays make it continuous; the two coordinate
conditions at a,b recover [a,b), proving it is an embedding. Applying this twice and
reindexing the two real coordinate sets gives the plane embedding. The complete module subsequently passed a warning-free build. The full content/source
overlay has no validation issues and settles every main property; the full generated proof check also passes without warnings.

Finite interpolation was obtained by the interval-valued Tietze extension theorem on a
finite closed subset. The diagonal sequential obstruction indexes coordinates by subsets
of naturals and selects the even terms of an arbitrary subsequence. These proofs avoid
additional set-theoretic assumptions.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
