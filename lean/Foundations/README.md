# Topology in the membership language

This Lake package builds with the pinned Lean toolchain and no other packages.
In the TBE repository, run the following command from `lean/Foundations`.
In an exported archive, run it from the unpacked root.

```sh
lake build --wfail
```

The standalone package uses the same modules as TBE. To check the import
boundary or create a self-contained copy, run these commands at the TBE
repository root. Export requires a fresh output path.

```sh
python3 tools/lean_foundations.py --list
python3 tools/lean_foundations.py --export foundations.zip
```

Start with `import TopologyByExample.Foundations`. The [migration guide](MIGRATION.md)
explains when to use the membership language, how to work with typed sets
and maps, and how to transfer a proof to a forcing condition. For a proof
you can edit, see `TopologyByExample.Foundations.Examples.CountableCube`.
Use `#requirements` to query registered proofs in the public library.
The original entry point `TopologyByExample.Forcing.Logic` remains available.

The entry point includes first-order semantics, symmetric forcing, and the
fourteen questions about topology. Examples in `Logic/LawTests.lean` and
`Logic/DefinitionTests.lean` build alongside it. Neither test module needs
to be imported by clients.

## First proof

```lean
import TopologyByExample.Forcing.Logic

open TopologyByExample.Forcing
open MembershipModel.Topology

example : Provable AxiomSystem.zermeloWithoutFoundation.theory
    CantorSeqCompact.formula := by
  apply AxiomSystem.prove_zermelo
  intro M _ _ _ _ _ w hw
  exact (CantorSeqCompact.holds M).mpr ((onCantor_iff hw _).mpr (Cube.cantor_seqCompact hw))
```

The theory uses Extensionality, Pairing, Union, Power Set, Separation and
inductive Infinity. The proof works with an arbitrary membership relation.
The last line uses the model's own ω, power set and open sets. The
completeness theorem gives a Hilbert derivation. The objects in that
derivation are first-order formulas, including individual instances of
Separation. Lean's classical metatheory is separate from the assumptions
on the membership structure.

## What the model satisfies

`M : MembershipModel` supplies a nonempty domain and a relation.
Extensionality, well-foundedness, transitivity and Choice are all separate
issues. `M.profile a` asserts every instance of the named axiom `a`.
`M.Models S.theory` asserts the requirements selected by `S.uses` plus
its additional sentences. These requirements are lower bounds. In
particular `S.drop .choice` leaves the truth of Choice open. To require
failure of choice functions, use `S.assuming choiceFunctions.not rfl`.

`AxiomSystem.zf` uses functional Replacement. The earlier presentation,
`zfWithCollection`, uses Collection. Over full ZF, `zf_equivalence.2.replay`
turns a proof from the Collection presentation into a proof from Replacement.
Use `zf_equivalence.1.replay` for the reverse direction. Both maps extend
to ZFC by applying `.add .choice` before `.replay`.

The distinction matters when dropping axioms. The proof of Collection
uses Foundation to show every set belongs to some stage of the cumulative
hierarchy and Power Set to construct the stages. With Foundation omitted,
`zf.drop .foundation` is equivalent to `zfWithoutFoundation`, while
`zfWithCollection.drop .foundation` is equivalent to `withCollection`.
The `regularity` family continues to assume Collection on both sides.

Use `.choice` for choice functions. A strict ordinal in this library is
internally well-ordered by membership. `M.OrdinalChoice` says that every set
is an image of such an ordinal. `OrdinalChoice.equivalence` proves its
equivalence to choice functions over `zfWithoutFoundation`. The theorem
`wellOrderable_iff` even works one set at a time.

The default `AxiomSystem.zfc` uses choice functions.
`AxiomSystem.zfc_equivalence` lets you replay proofs between this
presentation and `legacyZFC`, the one used in TBE's `zfcTheory` certificates.
The latter uses `.legacyOrdinalChoice`. Its sentence `zfcChoice` asks
for a surjection onto each set from a transitive set of transitive sets.

Here is a reason to track the presentation. `legacy_countermodel` gives
a countable model satisfying every remaining sentence of `legacyZFC`
after Foundation is dropped, in which Choice fails. The model has
self-singletons. Every set is an image of a set of these objects, and
such a source passes the older ordinal test. The construction preserves
all fourteen topology answers of the starting model.

```lean
import TopologyByExample.Forcing.Logic

open TopologyByExample.Forcing AxiomSystem MembershipModel.Topology

example : Provable (zfc.drop .foundation).theory CantorSequential.formula :=
  zfc_drop_sequential

example : legacyZFC.Needs CantorSequential.formula .foundation :=
  legacyZFC_sequential_needs.1
```

This example concerns sequentiality. Sequential compactness of Cantor
space already follows from the six axioms in the first example.

Natural numbers use the least inductive set, and countability means an
injection into that set. Induction in a general model is for definable
predicates. Only a separate argument such as `NameModel.Ground.read`
allows a name to be read as a Lean numeral.

## From a model proof to a forcing rule

The command `derive_membership R` compiles an ordinary definition of
a relation on the domain to a formula and proves its semantics.
`derive_forcing R` produces the condition for that formula on names.
The rules generated for predicates with parameters include
`.forcing.mono`, `.forcing.subst` and `.forcing.rename`.

Given an ordinary first-order theorem over a model, `derive_law` records
its named assumptions and proves first-order derivability by completeness.
`derive_forcing_law` specializes the law to the current condition.
Both commands use the original theorem name as input. Generated definitions
use camel case, so `exists_hartogs` gives `existsHartogs.assumptions`.
Here is a short example in the namespace of your choice.

```lean
import TopologyByExample.Forcing.Logic

open TopologyByExample.Forcing
open MembershipModel

def Overlap (M : MembershipModel) (a b : M.Domain) : Prop :=
  ∃ x ∈ a, x ∈ b

derive_membership Overlap
derive_forcing Overlap

theorem Overlap.symm {M : MembershipModel} {a b : M.Domain}
    (h : Overlap M a b) : Overlap M b a := by
  obtain ⟨x, ha, hb⟩ := h
  exact ⟨x, hb, ha⟩

derive_law Overlap.symm
derive_forcing_law Overlap.symm as Overlap.forcing.symm

example {P : ForcingOrder} {S : NameModel P} {p : P.Condition} {a b : S.Name}
    (h : Overlap.forcing S p a b) : Overlap.forcing S p b a := h.symm
```

A sufficient list belongs to the proof. For instance `Maps.total.assumptions`
is empty and `Maps.unique.assumptions` is `[.extensionality, .pairing]`.
`LawTests` gives two proofs of the empty set sentence, one using Separation
and one using Infinity. Use `S.Needs p a` for the stronger assertion that
deleting `a` loses all proofs of `p` in that background. For example,
`AxiomSystem.cantor_requires_realChoice` proves this for three statements
over ZF plus countable choice for sets of reals. It does not assert
equivalence of sequentiality and that choice principle.

## Working at a condition

`P.le q p` means that q strengthens p. A forced existential gives witnesses
densely below p. From `hf : Maps.forcing S p A B f` and `hx : S.mem p x A`,
`(hf.total hx).exists` gives a strengthening, a value in B and a forced graph
edge there. Use `.map` or `.bind` to continue a density argument. To compare
two values at p, use `hf.unique hy hz h.named` where h forces a theory
containing the two required axioms. `SequenceForcing` puts the infinite
index set and the limit of a subsequence at one common strengthening.

For a worked example read `CohenSupport`, `CohenFinite` and
`CohenSequential`. The set of Cohen reals has a symmetric name. Its
enumeration in Lean has no such name. The forcing proof constructs a
countable membership model via completeness. It does not produce an externally
well-founded countable transitive model.

## Applying a topology principle

All fourteen principles have an application rule in the model and
one at a forcing condition. Positive rules take the hypotheses of
the original definition in order. The variants for Tr and Mp are
called `onRelation` and `onSubsets`. F also takes a closed discrete
subset and a verified Hartogs ordinal.

```lean
import TopologyByExample.Forcing.Logic

open TopologyByExample.Forcing
open MembershipModel MembershipModel.Topology

example {P : ForcingOrder} {S : NameModel P} {p : P.Condition} {w X τ : S.Name}
    (h : S.ForcesTheory p AxiomSystem.zf.theory) (ht : T.forcing S p)
    (hw : Naturals.forcing S p w) (hs : IsTopology.forcing S p X τ)
    (hc : Compact.forcing S p w X τ) (hh : Hausdorff.forcing S p X τ)
    (hx : Small.forcing S p w X) : SeqCompact.forcing S p w X τ :=
  ht.onSpace hw hs hc hh hx h.named

example {P : ForcingOrder} {S : NameModel P} {p : P.Condition}
    (h : S.ForcesTheory p AxiomSystem.zf.theory) (hn : S.Forces p T.formula.not) :
    P.DenseBelow p fun q => ∃ w X τ,
      Naturals.forcing S q w ∧ T.Counterexample.forcing S q w X τ :=
  T.forcing.witness hn h.from_zf
```

`T.Counterexample` bundles the hypotheses and failure of the conclusion.
With an existing name for ω, use `T.forcing.find hn hw`. This needs no
axiom assumptions. Checking the result in the opposite direction with
`bad.refute hw h.named` uses Extensionality. A forced negative answer
rules out a positive answer at every strengthening. Simply failing to
force a positive answer at the starting condition is insufficient.

`h.named` selects assumptions that literally occur in a forced theory.
`h.from_zf` also derives inductive Infinity and Collection from ZF.
A proof of F's failure can use `F.forcing.find` with a given Hartogs ordinal.
Constructing that ordinal in `F.forcing.witness` uses Replacement.

## Using several answers at once

For a forced row `r`, `r.showRowAt hw h.canFind` supplies all the
counterexamples at one strengthening, with the same name for ω. Here
`h` forces `zfWithoutFoundation`. For the smaller six-axiom theory use
`h.canFind_of_no_F (by decide)` when the list does not request a
counterexample to F. One can also supply the exact assumptions for
each entry in `NameModel.CanFind`.

```lean
import TopologyByExample.Forcing.Logic

open TopologyByExample.Forcing
open MembershipModel MembershipModel.Topology Internal

example {P : ForcingOrder} {S : NameModel P} {p : P.Condition} {w : S.Name}
    (h : S.ForcesTheory p AxiomSystem.zermeloWithoutFoundation.theory)
    (hw : Naturals.forcing S p w)
    (r : S.Forces p (Row.formula [.no .J, .no .Hp])) :
    P.DenseBelow p fun q => ∃ X τ Y σ,
      J.Counterexample.forcing S q w X τ ∧ Hp.Counterexample.forcing S q w Y σ := by
  apply (r.showRowAt hw (h.canFind_of_no_F (by decide))).map
  intro q _ seen
  obtain ⟨X, τ, hx⟩ := seen.no .J
  obtain ⟨Y, σ, hy⟩ := seen.no .Hp
  exact ⟨X, τ, Y, σ, hx, hy⟩
```

`BinaryCohen.counterexamples` gives this conclusion in the symmetric
Cohen model. The two spaces can differ. For a positive entry one can
use `seen.yes .T` to recover the sentence at that same condition.
In TBE, `Forcing.Internal.RowWitnesses` also provides `r.showRow` and
`r.showRowAt` for the existing `IsNameDomain.Forces` interface.

## Where to start

All paths below are module names under `TopologyByExample.Forcing.Logic`.

| Module | Start with |
| --- | --- |
| `Theory`, `Fragments` | `M.profile .choice`, `M.Has .separation`, `S.drop .foundation` |
| `Completeness`, `Supports` | `S.prove`, `S.Needs p a`, `AxiomSystem.minimal_fragment` |
| `Principles`, `Answers` | the fourteen questions, signed lists and choice profiles |
| `Compile`, `DefinitionTests` | `derive_membership` for declarations, `set_definable` for local proofs |
| `FiniteInduction`, `Recursion` | induction on internal finite sets and recursion into a fixed set |
| `Restrictions`, `OrdinalRecursion` | `M.restrictTo f i`, `ho.recursionIn` with a fixed target, `ho.recursion` with Replacement |
| `CumulativeStages`, `StageRanks` | `Ordinal.stage`, `ranked`, `profile_collection_iff_replacement` |
| `Hartogs`, `ChoicePresentations` | `exists_hartogs`, `ordinalChoice_iff`, `legacy_iff` |
| `CubeLaws` | `CubeSplitting.proof`, `CountableCubes.proof` |
| `CantorChoice` | `CantorTight.equivalence`, `CantorFrechet.equivalence` |
| `LegacyCountermodel`, `LegacyCosts` | `legacy_countermodel`, `zfc_drop_sequential`, `legacyZFC_sequential_needs` |
| `SwitchPrinciples`, `Invariance` | changing Foundation while retaining answers to the fourteen questions |
| `CantorJ`, `MultipleChoiceLaw` | `J.implies_realChoice`, `Hp.implies_choice` |
| `CohenRow` | `BinaryCohen.row` forces the joint failure of J and Hp |
| `ParameterTests`, `OperationTests` | using definable parameters and operations in a comprehension |
| `Laws`, `ForcedLaws` | `derive_law` and `derive_forcing_law` |
| `RuleTests`, `RowWitnesses` | apply positive rules and extract simultaneous counterexamples |
| `ForcingPrinciples`, `Decisions` | forced questions and simultaneous decisions of their truth values |
| `ForcedTheory`, `SymmetricZF` | closure assumptions for individual axioms, and `K.forces_zf` |
| `CantorProfiles`, `CantorIndependence` | `CantorProfile.cases_model`, `AxiomSystem.independent_cantor_regularity` |

The splitting criterion uses an indexed family. Repeated columns are
allowed. Converting a surjection onto its range to an injection back into
the index set would require a separate justification in a model without
Choice.

The main TBE package also interprets this language in transitive classes
of sets and connects the forcing theorem here to the existing forcing
constructions. These bridges stay outside the standalone dependency graph.

Code is licensed under Apache 2.0. The library is primarily AI-authored, working
under the direction of David R. MacIver. File headers name the responsible
author, and module docstrings name the AI system.
