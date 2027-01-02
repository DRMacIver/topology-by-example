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

Use `.choice` for choice functions. A strict ordinal in this library is
internally well-ordered by membership. `M.OrdinalChoice` says that every set
is an image of such an ordinal. `OrdinalChoice.equivalence` proves its
equivalence to choice functions over `zfWithoutFoundation`. The theorem
`wellOrderable_iff` even works one set at a time.

The default `AxiomSystem.zfc` uses choice functions.
`AxiomSystem.zfc_equivalence` lets you replay proofs between this
presentation and `legacyZFC`, the one used in TBE's `zfcTheory` certificates.
The latter uses `.legacyOrdinalChoice`. Its sentence `zfcChoice` tests
whether a set is a transitive set of transitive sets.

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
| `Hartogs`, `ChoicePresentations` | `exists_hartogs`, `ordinalChoice_iff`, `legacy_iff` |
| `CubeLaws` | `CubeSplitting.proof`, `CountableCubes.proof` |
| `CantorChoice` | `CantorTight.equivalence`, `CantorFrechet.equivalence` |
| `LegacyCountermodel`, `LegacyCosts` | `legacy_countermodel`, `zfc_drop_sequential`, `legacyZFC_sequential_needs` |
| `SwitchPrinciples`, `Invariance` | changing Foundation while retaining answers to the fourteen questions |
| `CantorJ`, `MultipleChoiceLaw` | `J.implies_realChoice`, `Hp.implies_choice` |
| `CohenRow` | `BinaryCohen.row` forces the joint failure of J and Hp |
| `ParameterTests`, `OperationTests` | using definable parameters and operations in a comprehension |
| `Laws`, `ForcedLaws` | `derive_law` and `derive_forcing_law` |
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

Code is licensed under Apache 2.0. The file headers record authorship and
AI assistance.
