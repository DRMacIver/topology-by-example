# Boolean completions in the forcing library

A short guide to [Forcing/Boolean](../../../lean/TopologyByExample/Forcing/Boolean): how it is meant to be used,
which parts of it the models rest on, and which parts are general theory without a client. Paths are relative to
[Forcing](../../../lean/TopologyByExample/Forcing/README.md). [Four arguments of Rodrigues](rodrigues.md) explain
several of the choices made here.

## The unit of construction

**A construction is a diagram of forcing orders over a specified ground.** An individual countable transitive model
is only its endpoint. Store the forcing, the arrows, the names used by later stages and the hypotheses on the ground,
and state a reusable construction for every ground which satisfies them. A generic chooses a run through the
construction.

* **Three algebras.** `P.Values` is the external regular-open algebra, `P.SmallValues` resizes it, and `P.completion`
  consists of the opens coded in the ground. The last is complete for families coded there. To install unrestricted
  external completeness on it would change the mathematics. `P.booleanEmbedding` compares P with the positive
  conditions of its internal completion and identifies the generic extensions, values of names included.
* **Arrows.** Use the `CompleteEmbedding` of the library. Its reductions are convenient to prove for concrete posets.
  After completion the useful operations are projection, quotient and comparison of subalgebras.
  `Boolean/Factorization/Factor` gives the quotient as a ground name and recovers the prefix, both generics and the
  final model. In `Boolean/Algebra` the external arrows are injective complete homomorphisms, and connected limits use
  coherent tuples. Distinct parallel arrows already obstruct general binary products and coproducts (`Binary`). The
  axes of a product of posets give a correct square and a pullback (`Product`). Use products for mutually generic
  factors: no operation here amalgamates generics which were chosen separately.
* **Literal conditions.** Keep the original order beside its completion for fusion, closure and size estimates. Dense
  equivalence changes presentations, and a larger ground can even have other regular opens (`Boolean/ChangeGround`).
  A bound in the ground and an existential bound in the prefix extension give a
  [two-step bound in the ground](../../../lean/TopologyByExample/Forcing/Boolean/Total/Enumeration.lean),
  `twoStep_dense_bound_of_size`. The [finite-support induction](rodrigues.md#how-large-a-dense-presentation-is-needed)
  transfers this bound to the original successor orders and chooses one family of dense sets in the ground at limits.
* **Named objects.** `Boolean/Marked` adds finitely many named objects, and maps which keep their forced identity. A
  name can persist while a statement about it changes (`Marked/Example`). `Boolean/Joint` decides signed assertions
  together at their intended vertices. Their meet must be nonzero for one witness, and the top element if it is to
  hold for all generics. The counterexample with Cohen reals in `Joint/Separate` shows why separate existence proofs
  cannot be joined.
* **Earlier extensions.** [Joint/Earlier](../../../lean/TopologyByExample/Forcing/Boolean/Joint/Earlier.lean) asks
  whether a later name denotes an object of a given earlier extension, and `between` compares two cuts on one run.
  [Further forcing](../../../lean/TopologyByExample/Forcing/Boolean/Joint/EarlierExamples.lean) keeps the answer. At a
  limit a small set may be
  [captured at different stages](../../../lean/TopologyByExample/Forcing/Boolean/Joint/Capture.lean) for different
  generics.
* **Symmetry.** The [zero-one law](../../../lean/TopologyByExample/Forcing/Boolean/Reflector/Homogeneity.lean) needs
  invariance. This holds for a profile of the last universe, and has to be checked separately for named objects.

## Three ways to compose

1. For an ordinary proof in the library, `CTM.Builds α φ` is usually the cheapest interface, with `single`, `step`,
   `trans` and `mono`. A `Recipe` has a fixed finite length and a continuation for every generic. Pass a rich
   intermediate assertion, including the old model or a particular tree if needed, and forget it at the end.
   Replacing a recipe by one of Boolean completions keeps its length (`Recipe.boolean`).
2. For a name in the first ground, use `BooleanStage`, on fixed labels with a ground-coded table of comparison values.
   `Boolean/Label/Constant` computes the ordinary product literally. `Boolean/Total/Presentation` translates arbitrary
   `ForcedPosetData` by making names total. Mixed labels can enter the pool on a round trip, and the order and both
   generics are recovered. `Boolean/Label/Conditional` treats a Boolean choice between unrelated iterands, and
   `Boolean/Lottery/Coin` uses it.
3. After a run, `CTM.History.flatten` and `recover` present the whole run over its first ground and recover the filter
   at an arbitrary step. `Boolean/Tower` uses three names for the second poset. At unrelated generics, comparing
   columns by inclusion still gives a preorder. So flattening one run makes no claim about other branches of an
   external strategy. For a goal recognised by signed requests, `History.select` then restricts to a Boolean piece
   which guarantees the goal and keeps the original endpoint. This last step also checks strictness.

## Two tests of scale

**The profiles of a universe.** [Table](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Rows/Table.lean) has
the list `profiles` of the 101 assignments to the thirteen exact
[properties of a universe](../universe-combinations.md): five exceptional ones, and six for each of the sixteen cells.
Each has a strict recipe of positive length over any ground which satisfies GCH and has a binary Souslin tree, and
`realised_iff` says that no other assignment is realised.
[Lottery](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Spectrum/Lottery.lean) packs the recipes:
`exists_spectrum_profiles` gives **one Boolean forcing over any such ground** for which every generic gives a proper
extension with a listed profile, and each listed profile occurs. The truth values of the profiles are nonzero, pairwise
disjoint and have least upper bound one. `spectrum_of_recipes` does the same for any nonempty finite selection. This
packages witnesses which are already constructed. It does not find new profiles.
[Packed](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/Packed.lean) adds outcomes for twenty joint
requirements with further properties, over a ground with GCH and diamond. `UniverseProfile.le_value_iff` connects the
meet of the thirteen signed tests to the forcing relation for one closed sentence.
[Homogeneity](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Spectrum/Homogeneity.lean) proves that dense
homogeneity allows at most one profile over a fixed ground, so the lottery does not have this symmetry.

**Finding a construction.** The [search guide](search.md) gives queries for a profile, including partial
assignments and signed requests for additional properties. It also shows how to reconstruct a profile with one
constructor hidden. Over a fixed ground, dense homogeneity singles out the only possible profile once we know
one outcome. Questions about named objects still have to be checked together.

**Cichoń's diagram.** [Nine](../../../lean/TopologyByExample/Forcing/Cichon/Ambient/Nine.lean) is the place to start.
`Reflection.maximum_nine` gives a ccc poset over the ambient universe which forces the given initial ordinals to be
add(N), cov(N), b, non(M), cov(M), d, non(N), cof(N) and c. The inputs are uncountable and weakly increasing, the first
eight are regular, and the last satisfies $c^{\aleph_0}=c$. Neither GCH nor regularity of the last cardinal is assumed.
This is [Theorem 3.1 of Goldstern, Kellner, Mejía and Shelah](https://arxiv.org/pdf/1906.06608#page=8).
`maximum_ambient_joint` includes the Boolean statement and the sentence for the gaps. The construction uses a
finite-support iteration with dependencies (`Cichon/Preparation`, `Cichon/Iterands`, `Cichon/Bookkeeping`), complete
subalgebras which retain witnesses (`Cichon/Thinning`, `Cichon/Maximum`), and then reflection and comparison with the
original forcing semantics. `Cichon/Windows` computes least dependencies: that a name is countably generated does not
mean that the transitive set of all its dependencies is countable.

[Cube](../../../lean/TopologyByExample/Forcing/Cichon/Alephs/Cube.lean) is a separate conclusion over a chosen ground
with CH. One master generic gives 512 intermediate models, ordered exactly by inclusion of the nine strict gaps. Every
generic at a vertex can continue along a strict edge by a ccc quotient.
[`Master.supports_iff`](../../../lean/TopologyByExample/Forcing/Cichon/Alephs/Criterion.lean) treats finite diagrams
with prescribed finite indices of alephs and monotone continuum. This does not give the construction over an arbitrary
countable transitive model.

[Profiles](../../../lean/TopologyByExample/Forcing/Cichon/Alephs/Profiles.lean) compares the two. The bits which say
that b, non(M), cov(M), d and c exceed $\aleph_1$ form an increasing string. From all true to all false, the six groups
contain 448, 32, 16, 8, 7 and 1 patterns of gaps, and 15, 12, 6, 6, 12 and 2 of the 101 profiles. So 48 profiles occur
at no vertex. For the other 53 this shows agreement in five fields only. `Cichon/Return/Example` changes models: either
complete profile with CH is reached from any vertex in at most two strict Boolean steps which keep the reals. The
return from a universe without CH has to leave the ccc posets.

## What the models use

The following list groups the modules by their use. Directories are relative to `Forcing/Boolean`.

* **Used by the models of the universe properties:** the basic files on names, evaluation, truth values, recipes,
  measure and extensions at the top level; `Elementary` (elementary submodels and generics over them); `Reading`
  (catalogues and tables of names); `Product`; `Quotient/{ChainRule, Evaluation, Poset, Reduction}`;
  `ChangeGround/{GroundPoint, Truth, Values}`; `Factorization/Relation`;
  `Below/{Basic, Extension, Generic}`, `Joint/{Meet, Names, Request}`; `Lottery/{Selection, Sentence}`; and
  `GuidedIter/{GoodHeights, GoodModels, GoodParameters, MasterMarked, ThreadGeneric}`.
* **Used only for Cichoń's maximum and for the packed spectrum:** `Tower`, the rest of `Lottery`, most of `Label` and
  `Total`, `Algebra/{Basic, Correct, Pullback, Subobjects}`, about half of `Embedding`,
  `Factorization/{Coordinate, Join, Reading, Refinement, Second, Split}`,
  `Joint/{Canonical, Recipe, Semantics, Strict}`, `Quotient/{CCC, Density, Extension, Generic, Separated, Witness}`,
  and the files at the top level on ideals, matrices, projections, retractions, subalgebras and Tukey maps.
* **Used in the finite-support density bound:** `Label/Density` and the size bounds `Total/{Density, Enumeration}`.
* **General theory without a client:** `Marked`; the rest of `ChangeGround`, `Factorization`, `Quotient`, `Algebra`
  and `Joint`; `Embedding/{Coproduct, Factor, Product}`; `Label/Composition`; the
  presentations in `Total`; `Choice`, `DenseUnion`, `FilterLimits`, `IndexedEval` and `Maximum` at the top level; and two parts
  of `Reading`, on codes of Borel sets with their Boolean operations and names (`BorelCode`, `BorelOps`, `BorelNames`)
  and on direct limits of coherent systems of posets of length $\omega_2$ (`DirectSystem`, `DirectLimit`). Its main
  statements are that every complete embedding of ground posets is a two-step iteration
  (`Factorization.Factor.factorization`), associativity of quotients, `Total.Presentation.booleanPresentation`,
  `Embedding.Product.prod_hom_ext`, and the comparison of truth values between grounds.

The capture argument for iterations is outside this directory, in
[Iteration/Capture](../../../lean/TopologyByExample/Forcing/Iteration/Capture.lean) and
[Iteration/CaptureFamilies](../../../lean/TopologyByExample/Forcing/Iteration/CaptureFamilies.lean), and serves the
random and Mathias iterations. See also [how to pass a family to a later step](rodrigues.md#passing-a-family-to-a-later-step)
and the [roadmap](../../ROADMAP.md#boolean-completions).

This note was written by Codex (OpenAI’s AI model) and Claude (Anthropic's AI model) working under the direction of
David R. MacIver. The density, bookkeeping and search updates were written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
