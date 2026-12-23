# Forcing by Example, Boolean prototype

Checkpoint of 23 December 2026 on `codex/forcing-by-example-boolean`, based on
`064303eed`. The [initial questions](research.md) led to the following design.
The code is a checked prototype. The integration steps below are still pending.
Paths in this note are relative to [the Lean library](../../../lean/TopologyByExample/).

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
* In `Wip/BooleanAlgebra` the external arrows are injective complete
  homomorphisms. Connected limits use coherent tuples. Distinct parallel
  arrows already obstruct general binary products and coproducts
  (`Binary`). The axes of a forcing product give a correct square and a
  pullback (`Product`). Use forcing products for mutually generic factors.
  No operation here amalgamates arbitrary separately chosen generics.
  `Adjunction` handles the internal reflection of posets.
* Use `CompleteEmbedding` in the existing library. Its reductions are
  convenient to prove for concrete posets. After completion the useful
  operations are projection, quotient and comparison of subalgebras.
  `Wip/BooleanFactorization/Factor` gives the quotient as a ground name
  and recovers the prefix, both generics and the final model. Keep literal
  conditions for fusion, closure and size estimates. Dense equivalence
  changes presentations. Moving to a larger ground can even change which
  regular opens are available (`Wip/BooleanChangeGround`).
* `Wip/BooleanMarked` adds finitely many named objects and maps preserving
  their forced identity. A name can persist while a statement about it
  changes. See `Marked.cohen_answers`. `Wip/BooleanJoint` checks signed
  assertions together at their intended vertices. The meet must be nonzero
  for one witness and top for all generics. The Cohen counterexample in
  `Separate` guards against joining separate existential proofs.

## Three ways to compose

1. For an ordinary library proof, `CTM.Builds α φ` is usually the cheapest
   interface. Use `single`, `step`, `trans` and `mono`. A `Recipe` has a
   fixed finite length and a continuation for every generic. Pass a rich
   intermediate assertion, including the old model or a particular tree if
   needed. Forget it at the end. `Recipe.boolean` preserves length.
2. For a name in the initial ground, use `BooleanStage` on fixed labels with
   a ground-coded table of comparison values. `Wip/BooleanLabel/Constant`
   computes the ordinary product literally. `Wip/BooleanTotal/Presentation`
   translates arbitrary `ForcedPosetData` by totalising names. Mixed labels
   can enter the pool on a round trip. The order and both generics are
   recovered. `ForcedPosetData.forall_branch_iff` handles a Boolean choice
   between unrelated iterands. See `Wip/BooleanLottery/Coin` for a client.
3. After a run, `CTM.History.flatten` and `recover` present the whole run
   over its first ground and recover the filter at an arbitrary step.
   `Wip/BooleanTower` uses three names for the second poset. At unrelated
   generics, comparing columns by inclusion still gives a preorder. Thus
   flattening one run makes no uniformity claim about other branches of an
   external strategy. For a goal recognised by signed requests,
   `History.select` then restricts to a Boolean piece which guarantees the
   goal and keeps the original endpoint. This last step also checks strictness.

## Two different tests of scale

**The existing table.** [Snapshot](../../../lean/TopologyByExample/Wip/BooleanRows/Snapshot.lean)
checks the 93 complete profiles against the original Lean declarations in
[#1725](https://github.com/DRMacIver/topology-by-example/pull/1725) at
`e6ff22a0e`. The list agrees by reflexivity. There are five exceptional
profiles, 15 families with four choices and 14 coding families with two.
Each has a positive-length strict recipe over any ground satisfying GCH
with a binary Souslin tree. The eight entries without Lean proofs at
that snapshot are deliberately excluded.

[Lottery](../../../lean/TopologyByExample/Wip/BooleanSpectrum/Lottery.lean)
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

**Cichoń's diagram.** Start at
[Nine](../../../lean/TopologyByExample/Wip/BooleanAmbient/Nine.lean).
`Reflection.maximum_nine` gives a ccc poset over the ambient universe
forcing the supplied uncollapsed initial ordinals for add(N), cov(N),
b, non(M), cov(M), d, non(N), cof(N), c. The inputs are weakly increasing
and uncountable, the first eight are regular and the last satisfies
c^ℵ₀ = c. No GCH or regularity of the last cardinal is assumed.
`maximum_ambient_joint` includes the Boolean statement and the sentence
for the gaps. Compare [Goldstern, Kellner, Mejía and Shelah,
Theorem 3.1](https://arxiv.org/pdf/1906.06608#page=8).

The construction uses a finite-support iteration with dependencies
(`BooleanPreparation`, `BooleanIterands`, `BooleanBookkeeping`), complete
subalgebras retaining witnesses (`BooleanThinning`, `BooleanMaximum`), then
reflection and comparison with the original forcing semantics. The high
cost is constructing and interpreting the witnesses. Reusing them is cheap.
`BooleanWindows` computes least dependencies. Countable generation need
not mean that the entire transitive set of dependencies is countable.

[Cube](../../../lean/TopologyByExample/Wip/BooleanAlephs/Cube.lean)
is a separate conclusion over a chosen CH ground. One master generic
yields 512 intermediate models ordered exactly by inclusion of the nine
strict gaps. Every generic at a vertex can continue along a strict edge
by a ccc quotient. `Master.supports_iff` treats finite diagrams of
prescribed finite aleph indices with monotone continuum. This does not
promise the construction over an arbitrary preassigned CTM.

[Profiles](../../../lean/TopologyByExample/Wip/BooleanAlephs/Profiles.lean)
tests where the two calculations overlap. In this orientation the bits
for b, non(M), cov(M), d and c exceeding ℵ₁ form an increasing string.
In order from all true to all false the six groups contain 448, 32, 16,
8, 7 and 1 gap patterns. The matching counts among the original profiles
are 15, 12, 6, 6, 12 and 2. This prunes 40 profiles at every vertex.
For the other 53 it proves agreement on five fields only.
`BooleanReturn/Example` goes further by changing models. Either complete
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

The second branch depends on substantial code absent here. Reproduce in
a disposable checkout of that revision with its matching cached Mathlib.
Overlay this branch's `Forcing/Boolean`, both changed
`Forcing/RandomSouslin/Bounding` modules and `Wip/BooleanRows`. Put the
staged client under `Wip/BooleanSigned`. Adapt only the copied clients.
In `CohenGround` use `Book.Returns.values hr` for the last field after
`hI`. In `CodingNarrow` skip the new first conjunct of the right case in
both destructurings of `hB β hβ K hK`. Build
`TopologyByExample.Wip.BooleanSigned.Joint` with `--wfail`.
That overlay passed, including lint on all 34 staged modules and 85
compiled checks. Neither pull request was modified.

## Resume here

1. Keep this checkpoint separate from publication. The main parts are
   still under `Wip`. Split promotion by dependency order. Move the
   completion, embeddings, quotient, iteration, marked objects and
   request machinery under `Forcing/Boolean`. Put the preparation and
   thinning clients under `Forcing/Cichon`, the thirteen tests and
   recipes under `Forcing/Universe`. Lift shared syntax and stage
   definitions first. Verify no main imports of Wip or OpenProblems.
2. Before each integration checkpoint run the normal build, lint and
   catalogue checks, audit the import graph and measure the cold and warm
   builds. Update the library root and Lean guide only at promotion.
   Run the full repository gates before opening any PR. No PR at this
   prototype checkpoint.
3. When the #1727 dependencies are available, port the staged clients
   and use `Lottery.pack_recipes` with their thirteen-bit projections as
   the tests and their full predicates as the stronger demands. Prove
   the projections belong to the desired list first. This would keep
   the extra witnesses on the same forcing. Do not silently identify
   a particular witness with a whole positive Boolean piece.
4. For search, index the precondition, named witnesses, postcondition,
   preservation lemmas and limit hypotheses of each constructor.
   Use a common condition or a common realisation for conjunctions.
   Prioritise extracting reusable preservation arguments over adding
   isolated model names. Use the eight deferred rows as an independent
   test once their actual constructions are ready.

## Checks at the stopping point

At `a7d276e89` the targeted `lake build --wfail` passed for all 604
changed Lean modules in this checkout (11,550 jobs including dependencies).
The compiled checker passed 21 final checks including
independently stated targets for the spectrum, positivity and partition.
The isolated #1727 check is separate. The SHA-256 of the sorted paths'
`shasum -a 256` output from the repository root is
`6588d2e7c9f00af708e458c9fe66fa7b3e49ef5a71f4d96fd2673edd4ee669dd`.

The single lint process listing 604 targets exited with status 137.
Lint passed on all 24 import roots in separate processes after removing
a redundant `simp` attribute on `Joint.value_singleton`. All five roots
depending on that change were rechecked, as were the 21 compiled claims.
Repository-wide validation and CI remain for promotion.

For a repeat, lint each of the 24 import roots in a fresh process.
The linter checks their transitive imports too. Run in `lean/` using
the pinned cache.

```sh
modules=$(git diff --name-only 064303eed a7d276e89 -- . |
  grep '\.lean$' | sed -e 's|^lean/||' -e 's|/|.|g' -e 's|\.lean$||')
printf '%s\n' "$modules" | xargs lake build --wfail
printf '%s\n' "$modules" | python3 -c '
import pathlib, re, subprocess, sys
modules = set(sys.stdin.read().split())
imports = set()
for m in modules:
    source = pathlib.Path(m.replace(".", "/") + ".lean").read_text()
    imports.update(re.findall(r"^(?:public )?import (\S+)", source, re.M))
for root in sorted(modules - imports):
    subprocess.run(["lake", "lint", "--", "--no-build", root], check=True)
'
```

This note was written by Codex (OpenAI’s AI model) working under the direction of David R. MacIver.
