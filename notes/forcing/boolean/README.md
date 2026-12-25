# Forcing by Example, Boolean prototype

[Draft #1734](https://github.com/DRMacIver/topology-by-example/pull/1734)
on `codex/forcing-by-example-boolean`, based on `064303eed`. The
[initial questions](research.md) led to the following design. The Boolean
bridge and shared iteration lemmas build in the main library. Most clients
remain in `Wip` for design review. Paths below are relative to
[the Lean library](../../../lean/TopologyByExample/).

[Four arguments from Vinicius de Oliveira Rodrigues’s *Teoria dos Conjuntos*](rodrigues.md)
now connect the design to existing proofs. Start with the
[shared capture argument](../../../lean/TopologyByExample/Forcing/Iteration/Capture.lean)
and its [two applications](../../../lean/TopologyByExample/Forcing/Iteration/CaptureFamilies.lean).
The [remaining work](#resume-here) separates the mathematical gaps from the
work of moving checked clients into the main library.

The main gain so far is reuse across constructions. Replacing the two stage
arguments shortened the random and Mathias client files by 347 lines in
total, with their public statements unchanged. The shared lemmas also
provide the stronger finite-support conclusion about the family itself.
The density argument still spends most of its effort on definability,
name validity and choice in the ground. Keep that work behind
`twoStep_dense_bound_of_size`. The set of certified profiles is unchanged.

## What to keep

**Use a diagram over a specified ground as the unit of construction.** An
individual CTM is a useful endpoint. Store the forcing, arrows, names used by
later stages and the hypotheses on the ground. Quantify over grounds when
stating a reusable construction. A generic chooses a run through that construction.

* Start at [Forcing/Boolean](../../../lean/TopologyByExample/Forcing/Boolean).
  `P.Values` is the external regular-open algebra. `P.SmallValues` resizes
  it. `P.completion` consists of the opens coded in the ground. Prove
  completeness for families coded there. Installing unrestricted external
  completeness on that type would silently change the mathematics.
  `P.booleanEmbedding` compares P with the positive conditions of its
  internal completion and identifies generic extensions, including name values.
* In `Forcing/Boolean/Algebra` the external arrows are injective complete
  homomorphisms. Connected limits use coherent tuples. Distinct parallel
  arrows already obstruct general binary products and coproducts
  (`Binary`). The axes of a forcing product give a correct square and a
  pullback (`Product`). Use forcing products for mutually generic factors.
  No operation here amalgamates arbitrary separately chosen generics.
  `Adjunction` handles the internal reflection of posets.
* Use `CompleteEmbedding` in the existing library. Its reductions are
  convenient to prove for concrete posets. After completion the useful
  operations are projection, quotient and comparison of subalgebras.
  `Forcing/Boolean/Factorization/Factor` gives the quotient as a ground name
  and recovers the prefix, both generics and the final model. Keep literal
  conditions for fusion, closure and size estimates. Dense equivalence
  changes presentations. Moving to a larger ground can even change which
  regular opens are available (`Forcing/Boolean/ChangeGround`).
* `Forcing/Boolean/Marked` adds finitely many named objects and maps preserving
  their forced identity. A name can persist while a statement about it
  changes. See `Marked.cohen_answers`. `Forcing/Boolean/Joint` checks signed
  assertions together at their intended vertices. The meet must be nonzero
  for one witness and top for all generics. The Cohen counterexample in
  `Separate` guards against joining separate existential proofs.
* Use [Earlier.request](../../../lean/TopologyByExample/Forcing/Boolean/Joint/Earlier.lean)
  to ask whether a later name denotes an object of a particular earlier
  extension. `Earlier.between` compares two cuts on one run. In the
  [product test](../../../lean/TopologyByExample/Forcing/Boolean/Joint/EarlierExamples.lean)
  further forcing preserves the answer. At a limit a small set may be
  [captured at different stages](../../../lean/TopologyByExample/Forcing/Boolean/Joint/Capture.lean)
  for different generics.
* Retain a dense presentation alongside a completion. A bound in the
  ground and an existential bound in the prefix extension yield a
  [two-step bound in the ground](../../../lean/TopologyByExample/Forcing/Boolean/Total/Enumeration.lean).
  For symmetry, the [zero-one law](../../../lean/TopologyByExample/Forcing/Cichon/Reflector/Homogeneity.lean)
  requires invariance. This holds for a profile of the endpoint universe
  and needs checking separately for named objects.

## Three ways to compose

1. For an ordinary library proof, `CTM.Builds α φ` is usually the cheapest
   interface. Use `single`, `step`, `trans` and `mono`. A `Recipe` has a
   fixed finite length and a continuation for every generic. Pass a rich
   intermediate assertion, including the old model or a particular tree if
   needed. Forget it at the end. `Recipe.boolean` preserves length.
2. For a name in the initial ground, use `BooleanStage` on fixed labels with
   a ground-coded table of comparison values. `Forcing/Boolean/Label/Constant`
   computes the ordinary product literally. `Forcing/Boolean/Total/Presentation`
   translates arbitrary `ForcedPosetData` by totalising names. Mixed labels
   can enter the pool on a round trip. The order and both generics are
   recovered. `ForcedPosetData.forall_branch_iff` handles a Boolean choice
   between unrelated iterands. See `Forcing/Boolean/Lottery/Coin` for a client.
3. After a run, `CTM.History.flatten` and `recover` present the whole run
   over its first ground and recover the filter at an arbitrary step.
   `Forcing/Boolean/Tower` uses three names for the second poset. At unrelated
   generics, comparing columns by inclusion still gives a preorder. Thus
   flattening one run makes no uniformity claim about other branches of an
   external strategy. For a goal recognised by signed requests,
   `History.select` then restricts to a Boolean piece which guarantees the
   goal and keeps the original endpoint. This last step also checks strictness.

## Two different tests of scale

**The existing table.** [Snapshot](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Rows/Snapshot.lean)
checks the 93 complete profiles against the original Lean declarations in
[#1725](https://github.com/DRMacIver/topology-by-example/pull/1725) at
`e6ff22a0e`. The list agrees by reflexivity. There are five exceptional
profiles, 15 families with four choices and 14 coding families with two.
Each has a positive-length strict recipe over any ground satisfying GCH
with a binary Souslin tree. The eight entries without Lean proofs at
that snapshot are deliberately excluded.

[Lottery](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Spectrum/Lottery.lean)
is the shortest end-to-end test. `UniverseProfile.snapshot_spectrum` gives
**one Boolean forcing over any such ground**. Every generic gives a proper
extension with a listed profile. The 93 truth values are nonzero, pairwise
disjoint and have least upper bound one. Outside this list the values for
this forcing are zero. `spectrum_of_recipes` works for any nonempty finite
selection. This packages already constructed witnesses. It does not
discover new profiles or exclude profiles in other models.
`UniverseProfile.le_value_iff` connects the meet of the thirteen signed
tests to the original forcing relation on one closed sentence. The tests
are the internal set-theoretic predicates of `UniverseProfile.Holds`.
[Homogeneity](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Spectrum/Homogeneity.lean)
proves that dense homogeneity allows at most one positive profile over
a fixed ground. This rules out that symmetry for both the lottery and
the presentation whose completion gives the lottery.

**Cichoń's diagram.** Start at
[Nine](../../../lean/TopologyByExample/Forcing/Cichon/Ambient/Nine.lean).
`Reflection.maximum_nine` gives a ccc poset over the ambient universe
forcing the supplied uncollapsed initial ordinals for add(N), cov(N),
b, non(M), cov(M), d, non(N), cof(N), c. The inputs are weakly increasing
and uncountable, the first eight are regular and the last satisfies
c^ℵ₀ = c. No GCH or regularity of the last cardinal is assumed.
`maximum_ambient_joint` includes the Boolean statement and the sentence
for the gaps. Compare [Goldstern, Kellner, Mejía and Shelah,
Theorem 3.1](https://arxiv.org/pdf/1906.06608#page=8).

The construction uses a finite-support iteration with dependencies
(`Forcing/Cichon/Preparation`, `Forcing/Cichon/Iterands`, `Forcing/Cichon/Bookkeeping`), complete
subalgebras retaining witnesses (`Forcing/Cichon/Thinning`, `Forcing/Cichon/Maximum`), then
reflection and comparison with the original forcing semantics. The high
cost is constructing and interpreting the witnesses. Reusing them is cheap.
`Forcing/Cichon/Windows` computes least dependencies. Countable generation need
not mean that the entire transitive set of dependencies is countable.

[Cube](../../../lean/TopologyByExample/Forcing/Cichon/Alephs/Cube.lean)
is a separate conclusion over a chosen CH ground. One master generic
yields 512 intermediate models ordered exactly by inclusion of the nine
strict gaps. Every generic at a vertex can continue along a strict edge
by a ccc quotient. `Master.supports_iff` treats finite diagrams of
prescribed finite aleph indices with monotone continuum. This does not
promise the construction over an arbitrary preassigned CTM.

[Profiles](../../../lean/TopologyByExample/Forcing/Cichon/Alephs/Profiles.lean)
tests where the two calculations overlap. In this orientation the bits
for b, non(M), cov(M), d and c exceeding ℵ₁ form an increasing string.
In order from all true to all false the six groups contain 448, 32, 16,
8, 7 and 1 gap patterns. The matching counts among the original profiles
are 15, 12, 6, 6, 12 and 2. This prunes 40 profiles at every vertex.
For the other 53 it proves agreement on five fields only.
`Forcing/Cichon/Return/Example` goes further by changing models. Either complete
CH profile is reachable from any vertex in at most two strict Boolean
steps preserving the reals. Returning from non-CH requires leaving ccc.

## The second pull request

The [staged client](../../../staging/theory/forcing/BooleanSigned/Joint.lean)
was checked against [#1727](https://github.com/DRMacIver/topology-by-example/pull/1727)
at `8cc42da9d`. Its later `3f27c398e` has the same Lean and model data.
`Signed.all_recipes` uses a common GCH plus diamond ground for the 93
and all 19 added joint records. The latter involve 18 declarations,
11 underlying profiles and 70 signed requirements. Each recipe is checked
against the full predicate of the original existence proof. These are
separate recipes. The exact-spectrum theorem above covers the original 93.
The earlier 867 records and the implication audit were outside this test.

The second branch depends on substantial code absent here. In a disposable
checkout of `3f27c398e` with its matching cached Mathlib, overlay this branch’s
`Forcing/Boolean`, `Forcing/Iteration/{Capture,CaptureFamilies,Maximum}`, the
two changed `Forcing/RandomSouslin/Bounding` modules, `Forcing/FSRandom/Cichon`
and `Forcing/Mathias/Catch`. Add `Forcing/UniverseSpectrum/Rows` and put the staged client
under `Forcing/UniverseSpectrum/Signed`. Adapt only the copied clients. In `CohenGround` use
`Book.Returns.values hr` for the last field after `hI`. In `CodingNarrow` skip
the new first conjunct of the right case in both destructurings of
`hB β hβ K hK`. Build `TopologyByExample.Forcing.UniverseSpectrum.Signed.Joint` with
`--wfail`.

The repeat used this branch at `a27132710` with the Lean sources of
`8cc42da9d` and also included the `Wip` dependencies of
`BooleanJoint.Capture`, `BooleanJoint.EarlierExamples`,
`BooleanTotal.Enumeration` and `BooleanSpectrum.Homogeneity`. All of these
roots built together with the signed recipes. Lint passed on all 34 staged
modules. The combined checker passed the earlier 85 staged checks and 49
checks from this branch. The eight checks specific to the Cichoń
construction were run here only. This experiment left both source pull
requests unchanged.

The [85 signed claims](checks/signed-claims.json) include the statements
of the original existence theorems and their recipe counterparts. To
replay them, set `draft` to the absolute root of this branch’s checkout
and run the following in the overlay’s `lean/` directory after the build.

```sh
checks="$draft/notes/forcing/boolean/checks"
lake env lean --run "$draft/tools/check_catalogue.lean" \
  "$checks/signed-claims.json" "$checks/signed-imports.json"
```

## Resume here

1. **Use the new witnesses in a construction.** The random and Mathias
   proofs now use `StageCapture`. For the next iteration whose bookkeeping
   needs a whole family, pass the family returned by `finiteSupport_family`
   or `countableSupport_family` directly to the next step. Record whether
   the stage is chosen after seeing the generic. Keep the uniform window
   proofs for Cichoń’s maximum. At countable cofinality explicitly check
   bounded support before using capture.
2. **Finish the finite-support density induction.** The successor estimate
   in Rodrigues’s Lemma 16.3.7 is checked, including the maximum principle.
   [Theorem 16.4.12](rodrigues.md#how-large-a-dense-presentation-is-needed)
   remains. For infinite κ bounding each iterand’s density, aim at
   max(κ, |γ|) for the density at stage γ. Relate actual successor orders
   to `twoStepPoset`. At a limit assemble one ground family of dense sets
   from earlier stages, prove density of the union of their images and
   bound it in the ground. An external choice of one set per stage leaves
   a coding obligation. Start with the library’s finite-support order.
3. **Record what search can use.** Index each constructor by its ground
   hypotheses, named witnesses, preservation results, limit hypotheses
   and any dense set or symmetry proof. A dense homogeneity certificate
   rules out obtaining two profiles over the same ground by varying the
   generic. For signed conditions about a witness, test a joint meet on
   one run. A useful test of search is to hide one recipe, reconstruct
   its profile from shorter constructors and have Lean check the result.
   Reserve the eight deferred rows for a separate test once their actual
   proofs are ready.
4. **Extend the signed test when the #1727 dependencies are available.**
   Prove the thirteen-bit projections of the 19 joint records belong to
   the desired list. Use them as tests for `Lottery.pack_recipes` with
   the full predicates as the stronger demands. Establish what holds
   throughout a positive Boolean piece separately from what holds at
   one chosen witness.
5. **Promote by dependency order after design review.** The 32 modules
   under `Forcing/Boolean` and the new shared iteration lemmas are already
   in the library root. Lift shared syntax, embeddings and quotient
   constructions next, then total stages, marked objects and signed
   requests. Move the preparation and thinning clients to `Forcing/Cichon`
   and the thirteen tests and recipes to `Forcing/Universe`. Audit private
   imports and separate the general mixing helpers from their specialised
   clients. Check root imports, the ban on main-library imports of `Wip`
   or `OpenProblems`, and cold and warm costs at each promotion.

## Checks at the stopping point

The Lean tree at [`a27132710`](https://github.com/DRMacIver/topology-by-example/commit/a271327108b83b768226b9acf33c69efa8a2aa00)
is `49fe4acfdd6d8b7b18e05355f79627d52f699781`. The default build with
warnings as errors passed. All 618 changed modules below
`lean/TopologyByExample/` built and passed environment lint, including
the 579 under `Wip`. The main library, catalogue, certificates and solution
batches passed lint. Splitting the explicit list avoids the memory failure
of the first checkpoint. The default CI build omits the experimental clients.

The [compiled checks](checks/claims.json) include 20 separately stated
targets and 37 additional declaration and axiom checks. All 57 passed.
The main catalogue checked 48,509 claims and compared 5,824 decisions.
The 8,091 solution awards, cardinal ranks, scoring data and import boundary
also passed. Full pytest covered the content and site builds.

For a repeat, use the pinned cache, the
[normal repository checks](../../../docs/verification.md) and the following
additional commands from the repository root. The module list excludes the
root import file, which is checked by the default build.

```sh
modules=$(git diff --diff-filter=ACMR --name-only 064303eed HEAD -- lean/TopologyByExample |
  grep '\.lean$' | LC_ALL=C sort |
  sed -e 's|^lean/||' -e 's|/|.|g' -e 's|\.lean$||')
cd lean
printf '%s\n' "$modules" | xargs lake build --wfail
printf '%s\n' "$modules" | grep -v '\.Wip\.' |
  xargs lake env python3 ../tools/lean_solution_lint.py --only
printf '%s\n' "$modules" | grep '\.Wip\.' |
  xargs -n 45 lake env python3 ../tools/lean_solution_lint.py --only
lake env lean --run ../tools/check_catalogue.lean \
  ../notes/forcing/boolean/checks/claims.json \
  ../notes/forcing/boolean/checks/imports.json
```

This note was written by Codex (OpenAI’s AI model) working under the direction of David R. MacIver.
