/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Core.All
public import InfinitaryLogic.Descriptive.Part01
public import InfinitaryLogic.Descriptive.Part02
public import InfinitaryLogic.Methods.Part04
public import InfinitaryLogic.Scott.Part02

/-!
# `InfinitaryLogic.Descriptive.Part03`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: InfinitaryLogic.Descriptive.LopezEscobar
section _Consolidated_001

/-!
# The López–Escobar theorem (issue #10, Unit 6)

The public face of issue #10: the hard direction (`lopez_escobar`, `Methods/LopezEscobar/`) and
the easy direction (`lopezEscobar_easy`, `Descriptive/LopezEscobarEasy.lean`) packaged as the
two-directional equivalences.

* `lopezEscobar_iff` — over a countable relational vocabulary, a class of coded countable
  structures is Borel and isomorphism-invariant **iff** it is the model class of a single
  `L_ω₁ω`-sentence;
* `lopezEscobar_action_iff` — the same with invariance under the logic action of
  `S∞ = Equiv.Perm ℕ`, a rewrite by `actionInvariant_iff_isomorphismInvariant` (#27);
* `invariantMeasurableSets_eq_range_modelsOf` (and its isomorphism-invariant twin) — issue
  #28's post-#10 target 7, the collection equality
  `{B | MeasurableSet B ∧ ActionInvariant B} = Set.range ModelsOf`.  It lives here, in the
  López–Escobar facade, rather than in `Descriptive/InvariantMeasurableModels.lean`, so that
  the σ-algebra files stay below the hard theorem in the import order.

Only the hard direction is new; the reverse of each is the easy direction, and the action form
adds no mathematical content beyond the orbit = isomorphism identification.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure Set

variable {L : Language.{0, 0}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

/-- **The López–Escobar theorem**: over a countable relational vocabulary, a class of coded
countable structures is Borel and isomorphism-invariant exactly when it is the class of models
of a single `L_ω₁ω`-sentence.  The forward direction is the hard theorem of issue #10
(`lopez_escobar`); the reverse is `lopezEscobar_easy`. -/

theorem lopezEscobar_iff {B : Set (StructureSpace L)} :
    (MeasurableSet B ∧ IsomorphismInvariant B) ↔ ∃ φ : L.Sentenceω, B = ModelsOf φ := by
  constructor
  · rintro ⟨hB, hinv⟩
    exact lopez_escobar hB hinv
  · rintro ⟨φ, rfl⟩
    exact lopezEscobar_easy φ

/-- **The López–Escobar theorem, action form**: invariance under the logic action of
`S∞ = Equiv.Perm ℕ` may replace isomorphism invariance, by the orbit = isomorphism identity
`actionInvariant_iff_isomorphismInvariant` (#27). -/

theorem lopezEscobar_action_iff {B : Set (StructureSpace L)} :
    (MeasurableSet B ∧ ActionInvariant B) ↔ ∃ φ : L.Sentenceω, B = ModelsOf φ := by
  rw [actionInvariant_iff_isomorphismInvariant, lopezEscobar_iff]

/-! ## The collection equality (issue #28, target 7) -/

variable (L) in
/-- **The invariant Borel events are exactly the definable ones** (issue #28's post-#10
target 7): the collection of Borel, action-invariant classes is the range of `ModelsOf`.  No
closure operation is involved — this is the collection form of `lopezEscobar_action_iff`,
with the two membership statements differing only in the orientation of the equality. -/
theorem invariantMeasurableSets_eq_range_modelsOf :
    {B : Set (StructureSpace L) | MeasurableSet B ∧ ActionInvariant B} =
      Set.range (ModelsOf (L := L)) := by
  ext B
  rw [Set.mem_ofPred_eq, lopezEscobar_action_iff, Set.mem_range]
  exact ⟨fun ⟨φ, hφ⟩ => ⟨φ, hφ.symm⟩, fun ⟨φ, hφ⟩ => ⟨φ, hφ.symm⟩⟩

variable (L) in
/-- The same collection equality with isomorphism invariance in place of action invariance
(the two invariant σ-algebras agree — `actionInvariantMeasurableSpace_eq_isoInvariantMeasurableSpace`). -/
theorem isoInvariantMeasurableSets_eq_range_modelsOf :
    {B : Set (StructureSpace L) | MeasurableSet B ∧ IsomorphismInvariant B} =
      Set.range (ModelsOf (L := L)) := by
  ext B
  rw [Set.mem_ofPred_eq, lopezEscobar_iff, Set.mem_range]
  exact ⟨fun ⟨φ, hφ⟩ => ⟨φ, hφ.symm⟩, fun ⟨φ, hφ⟩ => ⟨φ, hφ.symm⟩⟩

end FirstOrder.Language

end

end _Consolidated_001

-- Source: InfinitaryLogic.Descriptive.InvariantSeparation
section _Consolidated_002

/-!
# Invariant analytic separation

An analytic set disjoint from an *invariant* analytic set can be separated from it by an
**invariant** Borel set (`invariant_analytic_separation`).  The proof iterates ordinary Lusin
separation (`AnalyticSet.measurablySeparable`) with the saturation of the separator under the
permutation action: each saturation is analytic (the action is continuous) and still disjoint
from the invariant excluded set, so it can be separated again; the union of the ω stages is
Borel and invariant.  No Borelness of the isomorphism relation is used.

Composed with López–Escobar (`lopez_escobar`), the invariant separator is the model class of one
`L_{ω₁ω}`-sentence: `sentence_separates_analytic_classes`.

## Classical background

The separation argument is the same iterative separation-and-saturation construction as Gao,
*Invariant Descriptive Set Theory* (CRC Press, 2009), Lemma 5.4.6, specialized to the
isomorphism action.  Marker, *Lectures on Infinitary Model Theory* (Cambridge, 2016),
Corollary 4.3.6 and Theorem 4.3.7, gives the invariant-separation and López–Escobar background
through interpolation (Corollary 4.24 and Theorem 4.25 in the Fall 2013 lecture notes).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open MeasureTheory Set

variable {L : Language.{0, 0}}

/-- The saturation of a set of structures under the permutation action. -/
def saturation (A : Set (StructureSpace L)) : Set (StructureSpace L) :=
  (fun p : Equiv.Perm ℕ × StructureSpace L => p.1 • p.2) '' (Set.univ ×ˢ A)

theorem mem_saturation {A : Set (StructureSpace L)} {y : StructureSpace L} :
    y ∈ saturation A ↔ ∃ (σ : Equiv.Perm ℕ) (x : StructureSpace L), x ∈ A ∧ σ • x = y := by
  simp only [saturation, Set.mem_image, Set.mem_prod, Set.mem_univ, true_and, Prod.exists]

theorem subset_saturation (A : Set (StructureSpace L)) : A ⊆ saturation A := fun x hx =>
  mem_saturation.mpr ⟨1, x, hx, one_smul _ _⟩

/-- The saturation of an analytic set is analytic: the action is continuous. -/
theorem analyticSet_saturation [Countable (Σ n, L.Relations n)] {A : Set (StructureSpace L)}
    (hA : AnalyticSet A) : AnalyticSet (saturation A) := by
  simpa only [saturation, Set.univ_prod] using
    (hA.preimage continuous_snd).image_of_continuous continuous_smul_action

theorem saturation_invariant (A : Set (StructureSpace L)) : ActionInvariant (saturation A) := by
  intro σ x
  constructor
  · intro hx
    obtain ⟨τ, y, hy, rfl⟩ := mem_saturation.mp hx
    exact mem_saturation.mpr ⟨σ * τ, y, hy, mul_smul σ τ y⟩
  · intro hx
    obtain ⟨τ, y, hy, hxy⟩ := mem_saturation.mp hx
    refine mem_saturation.mpr ⟨σ⁻¹ * τ, y, hy, ?_⟩
    rw [mul_smul, hxy, inv_smul_smul]

theorem disjoint_saturation {A B : Set (StructureSpace L)} (hB : ActionInvariant B)
    (hd : Disjoint B A) : Disjoint B (saturation A) := by
  apply Set.disjoint_left.mpr
  intro z hz hza
  obtain ⟨σ, x, hx, rfl⟩ := mem_saturation.mp hza
  exact Set.disjoint_left.mp hd ((hB σ x).mpr hz) hx

/-- **Invariant analytic separation.**  An analytic set disjoint from an invariant analytic set
is contained in an invariant Borel set disjoint from it.  Iterated saturation; no Borel
isomorphism relation is used. -/
theorem invariant_analytic_separation [Countable (Σ n, L.Relations n)]
    {A B : Set (StructureSpace L)} (hA : AnalyticSet A) (hB : AnalyticSet B)
    (hinv : ActionInvariant B) (hd : Disjoint A B) :
    ∃ C, A ⊆ C ∧ Disjoint B C ∧ MeasurableSet C ∧ ActionInvariant C := by
  classical
  obtain ⟨D₀, hA₀, hB₀, hm₀⟩ := hA.measurablySeparable hB hd
  let Good := {D : Set (StructureSpace L) // MeasurableSet D ∧ Disjoint B D}
  have next_exists (D : Good) : ∃ E : Good, saturation D.val ⊆ E.val := by
    have hdis := disjoint_saturation hinv D.property.2
    obtain ⟨E, hDE, hBE, hmE⟩ :=
      (analyticSet_saturation D.property.1.analyticSet).measurablySeparable hB hdis.symm
    exact ⟨⟨E, hmE, hBE⟩, hDE⟩
  choose next hnext using next_exists
  let D : ℕ → Good := Nat.rec ⟨D₀, hm₀, hB₀⟩ (fun _ prev => next prev)
  have hstep (n : ℕ) : saturation (D n).val ⊆ (D (n + 1)).val := hnext (D n)
  refine ⟨⋃ n, (D n).val, ?_, ?_, ?_, ?_⟩
  · exact hA₀.trans (Set.subset_iUnion (fun n => (D n).val) 0)
  · apply Set.disjoint_left.mpr
    intro x hx hy
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hy
    exact Set.disjoint_left.mp (D n).property.2 hx hn
  · exact MeasurableSet.iUnion fun n => (D n).property.1
  · have forward (σ : Equiv.Perm ℕ) (x : StructureSpace L)
        (hx : x ∈ ⋃ n, (D n).val) : σ • x ∈ ⋃ n, (D n).val := by
      obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hx
      exact Set.mem_iUnion.mpr ⟨n + 1, hstep n (mem_saturation.mpr ⟨σ, x, hn, rfl⟩)⟩
    intro σ x
    refine ⟨forward σ x, ?_⟩
    intro hx
    simpa only [inv_smul_smul] using forward σ⁻¹ (σ • x) hx

/-- **A sentence separates an analytic class from a disjoint invariant analytic class**, by
López–Escobar applied to the invariant separator. -/
theorem sentence_separates_analytic_classes [L.IsRelational] [Countable (Σ n, L.Relations n)]
    {A B : Set (StructureSpace L)} (hA : AnalyticSet A) (hB : AnalyticSet B)
    (hinv : ActionInvariant B) (hd : Disjoint A B) :
    ∃ θ : L.Sentenceω, A ⊆ ModelsOf θ ∧ Disjoint B (ModelsOf θ) := by
  obtain ⟨C, hAC, hBC, hmC, hiC⟩ := invariant_analytic_separation hA hB hinv hd
  obtain ⟨θ, hθ⟩ := lopez_escobar hmC ((actionInvariant_iff_isomorphismInvariant C).mp hiC)
  exact ⟨θ, hθ ▸ hAC, hθ ▸ hBC⟩

end FirstOrder.Language

end

end _Consolidated_002

-- Source: InfinitaryLogic.Descriptive.SentenceRecovery
section _Consolidated_003

/-!
# Recovering Borel data by sentences

## Truth sequences

`sentenceTheory θ c` is the truth sequence of a countable list of sentences `θ` at the coded
structure `c`.  It is measurable (`measurable_sentenceTheory`) and isomorphism-invariant
(`sentenceTheory_eq_of_iso`).  These basics stay here, below any use of Silver: the spectrum
characterization (`Conditional/SentenceSpectrum.lean`) consumes them, and observable recovery
need not import it.

## Relative López–Escobar

`sentence_pullback_of_iso_compatible`: a Borel predicate on a standard Borel family of
structures that is constant on isomorphic outputs is the pullback of one sentence.  The proof
saturates the two images, separates them by `sentence_separates_analytic_classes`, and reads the
sentence back along the family.  The antichain form `sentence_pullback_on_antichain`, where
isomorphism compatibility is automatic, is a corollary.

## Cantor parameters

On a Borel Cantor isomorphism antichain, countably many sentences recover every parameter bit
(`sentences_recover_cantor`, `sentenceTheory_eq_parameter`).  Hence a class on which every
countable sentence list has countably many realized truth sequences carries no such antichain
(`no_antichain_of_countable_sentence_spectra`), so such a class is thin
(`isThinOn_of_countable_sentence_spectra`), and a sentence with that property on its countable
models is thin (`thin_of_countable_sentence_spectra`).  The converse needs Silver and lives in
`Conditional/SentenceSpectrum.lean`; the single-sentence-split form on a presentation of the
classes is `Descriptive/SentenceSplits.lean`.

## Classical background

López–Escobar is Marker, *Lectures on Infinitary Model Theory* (Cambridge, 2016),
Theorem 4.3.7; Gao, *Invariant Descriptive Set Theory* (CRC Press, 2009), Theorem 11.3.6, is
an alternative exposition.  The relative form on a Borel family and the recovery of Cantor
parameters are derived here from invariant separation; these formulations are not claimed to
occur in the sources.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v x

namespace FirstOrder.Language

open MeasureTheory Set

/-! ## Truth sequences

The truth-sequence basics are stated for every `L : Language.{u, v}`: they use only `ModelsOf`,
its measurability, and its isomorphism invariance, all of which are universe-polymorphic.  The
recovery theorems below them stay at `Language.{0, 0}`. -/

section TruthSequences

variable {L : Language.{u, v}} [L.IsRelational]

/-- The truth sequence of a countable list of sentences at a coded structure. -/
noncomputable def sentenceTheory (θ : ℕ → L.Sentenceω) (c : StructureSpace L) : ℕ → Bool :=
  fun n => @decide (c ∈ ModelsOf (θ n)) (Classical.propDecidable _)

theorem measurable_sentenceTheory (θ : ℕ → L.Sentenceω) : Measurable (sentenceTheory θ) := by
  apply Measurable.of_eval
  intro n
  apply measurable_to_bool
  convert modelsOf_measurableSet (θ n) using 1
  ext c
  simp [sentenceTheory]

theorem sentenceTheory_eq_of_iso (θ : ℕ → L.Sentenceω) {c d : StructureSpace L}
    (h : (structureIsoSetoid L).r c d) : sentenceTheory θ c = sentenceTheory θ d := by
  funext n
  simp only [sentenceTheory]
  congr 1
  exact propext ((isomorphismInvariant_modelsOf (θ n)) c d h)

end TruthSequences

variable {L : Language.{0, 0}} [L.IsRelational] [Countable (Σ n, L.Relations n)]

/-! ## Relative López–Escobar -/

/-- **Relative López–Escobar.**  A Borel predicate on a standard Borel family of structures that
respects isomorphism of the outputs is the pullback of one sentence.  No antichain is required,
and the family may have repetitions. -/
theorem sentence_pullback_of_iso_compatible {X : Type x} [MeasurableSpace X]
    [StandardBorelSpace X] (f : X → StructureSpace L) (hf : Measurable f)
    (U : Set X) (hU : MeasurableSet U)
    (hiso : ∀ x y, (structureIsoSetoid L).r (f x) (f y) → (x ∈ U ↔ y ∈ U)) :
    ∃ θ : L.Sentenceω, ∀ x, f x ∈ ModelsOf θ ↔ x ∈ U := by
  let A := saturation (f '' U)
  let B := saturation (f '' Uᶜ)
  have hA : AnalyticSet A := analyticSet_saturation (hU.analyticSet_image hf)
  have hB : AnalyticSet B := analyticSet_saturation (hU.compl.analyticSet_image hf)
  have hd : Disjoint A B := by
    apply Set.disjoint_left.mpr
    intro z hzA hzB
    obtain ⟨σ, a, ⟨x, hx, rfl⟩, hσ⟩ := mem_saturation.mp hzA
    obtain ⟨τ, b, ⟨y, hy, rfl⟩, hτ⟩ := mem_saturation.mp hzB
    apply hy
    apply (hiso x y ?_).mp hx
    apply (orbit_iff_iso (f x) (f y)).mp
    refine ⟨τ⁻¹ * σ, ?_⟩
    rw [mul_smul, hσ, ← hτ, inv_smul_smul]
  obtain ⟨θ, hpos, hneg⟩ :=
    sentence_separates_analytic_classes hA hB (saturation_invariant _) hd
  refine ⟨θ, fun x => ⟨?_, ?_⟩⟩
  · intro hθ
    by_contra hx
    exact Set.disjoint_left.mp hneg (subset_saturation _ ⟨x, hx, rfl⟩) hθ
  · intro hx
    exact hpos (subset_saturation _ ⟨x, hx, rfl⟩)

/-- On an isomorphism antichain every Borel predicate is the pullback of one sentence:
compatibility with isomorphism is automatic. -/
theorem sentence_pullback_on_antichain {X : Type x} [MeasurableSpace X]
    [StandardBorelSpace X] (f : X → StructureSpace L) (hf : Measurable f)
    (hanti : ∀ x y, x ≠ y → ¬ (structureIsoSetoid L).r (f x) (f y))
    (U : Set X) (hU : MeasurableSet U) :
    ∃ θ : L.Sentenceω, ∀ x, f x ∈ ModelsOf θ ↔ x ∈ U :=
  sentence_pullback_of_iso_compatible f hf U hU fun x y h => by
    by_contra hne
    exact hanti x y (fun hxy => hne (hxy ▸ Iff.rfl)) h

/-! ## Cantor parameters -/

/-- Cantor space is Polish: second countable and completely metrizable, from the countable
product instances.  Local to this file. -/
private theorem polishSpace_cantor : PolishSpace (ℕ → Bool) :=
  PolishSpace.mk

attribute [local instance] polishSpace_cantor

/-- **Sentences recover the Cantor parameter** on a Borel isomorphism antichain: each bit is the
truth of one sentence. -/
theorem sentences_recover_cantor (f : (ℕ → Bool) → StructureSpace L) (hf : Measurable f)
    (hanti : ∀ x y, x ≠ y → ¬ (structureIsoSetoid L).r (f x) (f y)) :
    ∃ θ : ℕ → L.Sentenceω, ∀ x n, f x ∈ ModelsOf (θ n) ↔ x n = true := by
  have h (n : ℕ) : ∃ θ : L.Sentenceω, ∀ x, f x ∈ ModelsOf θ ↔ x n = true :=
    sentence_pullback_on_antichain f hf hanti {x | x n = true}
      ((isClosed_eq (continuous_apply n) continuous_const).measurableSet)
  choose θ hθ using h
  exact ⟨θ, fun x n => hθ n x⟩

omit [Countable (Σ n, L.Relations n)] in
theorem sentenceTheory_eq_parameter (f : (ℕ → Bool) → StructureSpace L) (θ : ℕ → L.Sentenceω)
    (hθ : ∀ x n, f x ∈ ModelsOf (θ n) ↔ x n = true) (x : ℕ → Bool) :
    sentenceTheory θ (f x) = x := by
  funext n
  simp only [sentenceTheory, hθ]
  cases x n <;> rfl

/-- A class on which every countable sentence list has countably many realized truth sequences
carries no Borel Cantor isomorphism antichain. -/
theorem no_antichain_of_countable_sentence_spectra (C : Set (StructureSpace L))
    (hsmall : ∀ θ : ℕ → L.Sentenceω, (sentenceTheory θ '' C).Countable)
    (f : (ℕ → Bool) → StructureSpace L) (hf : Measurable f) (hC : ∀ x, f x ∈ C) :
    ¬ (∀ x y, x ≠ y → ¬ (structureIsoSetoid L).r (f x) (f y)) := by
  intro hanti
  obtain ⟨θ, hθ⟩ := sentences_recover_cantor f hf hanti
  have hsub : Set.univ ⊆ sentenceTheory θ '' C := fun x _ =>
    ⟨f x, hC x, sentenceTheory_eq_parameter f θ hθ x⟩
  have : Countable (ℕ → Bool) := Set.countable_univ_iff.mp ((hsmall θ).mono hsub)
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg fun k => !(g k k)
  have he := congrFun hn n
  simp at he

/-- **Countable sentence spectra give thinness** on an arbitrary class: the sufficient direction,
without Silver, and with no Borelness or invariance assumption on the class. -/
theorem isThinOn_of_countable_sentence_spectra (C : Set (StructureSpace L))
    (hsmall : ∀ θ : ℕ → L.Sentenceω, (sentenceTheory θ '' C).Countable) :
    IsThinOn (structureIsoSetoid L) C := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable (StructureSpace L)
  intro hperfect
  obtain ⟨f, hf, hm, ha⟩ := hperfect.hasCantorAntichainOn
  exact no_antichain_of_countable_sentence_spectra C hsmall f hf.measurable hm ha

/-- **Countable sentence spectra give thinness**: the sufficient direction, without Silver. -/
theorem thin_of_countable_sentence_spectra (φ : L.Sentenceω)
    (hsmall : ∀ θ : ℕ → L.Sentenceω, (sentenceTheory θ '' ModelsOf φ).Countable) :
    φ.IsThinOnNatModels :=
  isThinOn_of_countable_sentence_spectra (ModelsOf φ) hsmall

end FirstOrder.Language

end

end _Consolidated_003

-- Source: InfinitaryLogic.Descriptive.SentenceObservables
section _Consolidated_004

/-!
# Borel observables are sentence truths

Relative López–Escobar for Borel families of structures, allowing repetitions and
non-isomorphic members with the same observable.  Everything here is below Silver: the only
input is `sentence_pullback_of_iso_compatible`.

* `sentences_recover_observable`: a measurable Cantor-valued invariant `p` of a Borel family `f`
  is exactly `sentenceTheory θ (f x)` for some countable sentence list `θ`.
* `sentences_encode_observable`: the target may be any countably separated measurable space,
  through a measurable injection into Cantor space.
* `sentence_classification_iff_borel_classification`: on a Borel class, a Borel complete
  invariant exists iff a complete countable list of sentences does.

No selector of representatives is built, and no Borel map into the syntax of sentences is
claimed: the sentence list exists for the chosen observable, by classical choice.  The
thinness corollary (a Borel complete invariant on a thin class forces countably many classes)
needs the spectrum characterization and lives in `Conditional/SentenceSpectrum.lean`.

## Classical background

Countable separating families and Borel complete invariants: Gao, *Invariant Descriptive Set
Theory* (CRC Press, 2009), Proposition 5.4.4.  The observable-recovery statements here are
derived from the project's sentence-recovery API and are not claimed to occur in that form in
the source.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe x y

namespace FirstOrder.Language

open MeasureTheory Set

variable {L : Language.{0, 0}} [L.IsRelational] [Countable (Σ n, L.Relations n)]

/-- **A Borel Cantor-valued invariant of a Borel family is a sequence of sentence truths** on
that family.  The invariant need not be complete. -/
theorem sentences_recover_observable {X : Type x} [MeasurableSpace X] [StandardBorelSpace X]
    (f : X → StructureSpace L) (hf : Measurable f) (p : X → (ℕ → Bool)) (hp : Measurable p)
    (hiso : ∀ x y, (structureIsoSetoid L).r (f x) (f y) → p x = p y) :
    ∃ θ : ℕ → L.Sentenceω, ∀ x, sentenceTheory θ (f x) = p x := by
  have h (n : ℕ) : ∃ θ : L.Sentenceω, ∀ x, f x ∈ ModelsOf θ ↔ p x n = true := by
    apply sentence_pullback_of_iso_compatible f hf {x | p x n = true}
      ((measurable_pi_apply n).comp hp (measurableSet_singleton true))
    intro x y hxy
    change p x n = true ↔ p y n = true
    rw [hiso x y hxy]
  choose θ hθ using h
  refine ⟨θ, fun x => ?_⟩
  funext n
  simp only [sentenceTheory, hθ]
  cases p x n <;> rfl

/-- Countably separated targets: the chosen measurable injection encodes observables, not
representatives of isomorphism classes. -/
theorem sentences_encode_observable {X : Type x} {Y : Type y} [MeasurableSpace X]
    [StandardBorelSpace X]
    [MeasurableSpace Y] [MeasurableSpace.CountablySeparated Y]
    (f : X → StructureSpace L) (hf : Measurable f) (p : X → Y) (hp : Measurable p)
    (hiso : ∀ x y, (structureIsoSetoid L).r (f x) (f y) → p x = p y) :
    ∃ (e : Y → (ℕ → Bool)) (θ : ℕ → L.Sentenceω),
      Measurable e ∧ Function.Injective e ∧ ∀ x, sentenceTheory θ (f x) = e (p x) := by
  obtain ⟨e, he, hi⟩ := MeasurableSpace.measurable_injection_nat_bool_of_countablySeparated Y
  obtain ⟨θ, hθ⟩ := sentences_recover_observable f hf (e ∘ p) (he.comp hp)
    (fun x y h => congrArg e (hiso x y h))
  exact ⟨e, θ, he, hi, hθ⟩

/-- **Smooth classification is sentence classification** on a Borel class: a Borel complete
invariant with Cantor target exists iff a complete countable list of sentences does. -/
theorem sentence_classification_iff_borel_classification (C : Set (StructureSpace L))
    (hC : MeasurableSet C) :
    (∃ θ : ℕ → L.Sentenceω, ∀ c d : C,
      (structureIsoSetoid L).r c.val d.val ↔ sentenceTheory θ c.val = sentenceTheory θ d.val) ↔
    (∃ p : C → (ℕ → Bool), Measurable p ∧ ∀ c d : C,
      (structureIsoSetoid L).r c.val d.val ↔ p c = p d) := by
  constructor
  · rintro ⟨θ, hθ⟩
    exact ⟨fun c => sentenceTheory θ c.val,
      (measurable_sentenceTheory θ).comp measurable_subtypeVal, hθ⟩
  · rintro ⟨p, hp, hi⟩
    have : StandardBorelSpace C := hC.standardBorel
    obtain ⟨θ, hθ⟩ := sentences_recover_observable (fun c : C => c.val)
      measurable_subtypeVal p hp (fun x y h => (hi x y).mp h)
    exact ⟨θ, fun c d => by rw [hθ c, hθ d]; exact hi c d⟩

end FirstOrder.Language

end

end _Consolidated_004

-- Source: InfinitaryLogic.Descriptive.SentenceSplits
section _Consolidated_005

/-!
# Thinness from single-sentence splits on a presentation of the classes

`thin_of_countable_sentence_spectra` derives thinness from countably many realized truth
sequences for every countable list of sentences, on codes.  A classification argument
naturally delivers something stated on a **presentation** of the isomorphism classes rather
than on codes: a type `Q`, a map `classOf : C → Q`, and a truth predicate `truth` that is actual
satisfaction read back through `classOf`, such that for each single sentence one of its two
truth sides contains only countably many points of `Q`.

* `countable_sentenceTheory_image_of_splits` (the bridge): single-sentence splits on the
  presentation give countably many realized truth sequences on `C` for every sentence list.
  Off the countable union of the exceptional sides, the whole truth sequence is constant
  (`countable_range_of_splits`), and `htruth` transfers the count to the codes.
* `isThinOn_of_countable_sentence_splits`: thinness of `C`, through the arbitrary-class
  recovery argument `isThinOn_of_countable_sentence_spectra`.
* `Sentenceω.isThinOnNatModels_of_countable_sentence_splits`: the sentence-specific corollary.

`Q` is any type presenting `C`.  `classOf` need not be surjective, injective, or measurable; no
σ-algebra on `Q` is assumed or produced.  No hypothesis that equality in `Q` reflects or preserves
isomorphism is imposed or used (under the countable-signature endpoint's assumptions, satisfaction
compatibility does imply reflection through Scott sentences; the proof neither establishes nor
uses that).  Only `htruth` and `hsplit` are used.  Nothing here needs Silver, ranks, Scott
isolation, or Borelness of `C`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder.Language

open Set

section Bridge

variable {L : Language.{u, v}} [L.IsRelational]

/-- **The bridge.**  If each single sentence has a countable truth side on a presentation of the
classes of `C`, then every countable sentence list realizes countably many truth sequences
on `C`.  Stated for every `L : Language.{u, v}`; no countability of the signature is consumed. -/
theorem countable_sentenceTheory_image_of_splits (C : Set (StructureSpace L)) {Q : Type w}
    (classOf : C → Q) (truth : L.Sentenceω → Q → Prop)
    (htruth : ∀ θ c, truth θ (classOf c) ↔ c.1 ∈ ModelsOf θ)
    (hsplit : ∀ θ, ({q | truth θ q} : Set Q).Countable ∨
      ({q | ¬ truth θ q} : Set Q).Countable)
    (θ : ℕ → L.Sentenceω) : (sentenceTheory θ '' C).Countable := by
  classical
  let g : Q → ℕ → Bool := fun q n => decide (truth (θ n) q)
  have hrange : (Set.range g).Countable :=
    countable_range_of_splits (fun n q => truth (θ n) q) g
      (fun q q' h => funext fun n => decide_eq_decide.mpr (h n)) (fun n => hsplit (θ n))
  refine hrange.mono ?_
  rintro _ ⟨c, hc, rfl⟩
  refine ⟨classOf ⟨c, hc⟩, funext fun n => ?_⟩
  exact decide_eq_decide.mpr (htruth (θ n) ⟨c, hc⟩)

end Bridge

variable {L : Language.{0, 0}} [L.IsRelational] [Countable (Σ n, L.Relations n)]

/-- **Thinness from single-sentence splits** on a presentation of the classes of `C`. -/
theorem isThinOn_of_countable_sentence_splits (C : Set (StructureSpace L)) {Q : Type w}
    (classOf : C → Q) (truth : L.Sentenceω → Q → Prop)
    (htruth : ∀ θ c, truth θ (classOf c) ↔ c.1 ∈ ModelsOf θ)
    (hsplit : ∀ θ, ({q | truth θ q} : Set Q).Countable ∨
      ({q | ¬ truth θ q} : Set Q).Countable) :
    IsThinOn (structureIsoSetoid L) C :=
  isThinOn_of_countable_sentence_spectra C
    (countable_sentenceTheory_image_of_splits C classOf truth htruth hsplit)

/-- The sentence-specific corollary: single-sentence splits on a presentation of the countable
models of `φ` give thinness of `φ`. -/
theorem Sentenceω.isThinOnNatModels_of_countable_sentence_splits (φ : L.Sentenceω) {Q : Type w}
    (classOf : ModelsOf φ → Q) (truth : L.Sentenceω → Q → Prop)
    (htruth : ∀ θ c, truth θ (classOf c) ↔ c.1 ∈ ModelsOf θ)
    (hsplit : ∀ θ, ({q | truth θ q} : Set Q).Countable ∨
      ({q | ¬ truth θ q} : Set Q).Countable) :
    φ.IsThinOnNatModels :=
  isThinOn_of_countable_sentence_splits (ModelsOf φ) classOf truth htruth hsplit

end FirstOrder.Language

end

end _Consolidated_005

-- Source: InfinitaryLogic.Descriptive.SmallVocabularyTransport
section _Consolidated_006

/-!
# Descriptive transport through the small-vocabulary presentation

The coded descriptive theorems are stated for `L : Language.{0, 0}`.  Through the chosen
presentation `lang L` and its code homeomorphism (`Descriptive/SmallVocabulary.lean`) and formula
lift (`Descriptive/SmallVocabularyLift.lean`), each of them yields a statement for every countable
relational `L : Language.{u, v}`.  The underlying small-universe proofs are unchanged; every
theorem here is a transport.

* **Truth sequences**: `sentenceTheory_code` (the truth sequence of a code along a list of the
  small presentation is the truth sequence of the original along the lifted list) and its image
  form `sentenceTheory_image_code`.
* **Sets of codes**: measurability and isomorphism invariance transfer along `code` in both
  directions (`measurableSet_image_code_iff`, `isomorphismInvariant_image_code_iff`).
* **López–Escobar** (`SmallVocabulary.lopezEscobar_iff`), the **relative pullbacks**
  (`SmallVocabulary.sentence_pullback_of_iso_compatible`, `…_on_antichain`), **Cantor recovery**
  (`SmallVocabulary.sentences_recover_cantor`), and **observable recovery and encoding**
  (`SmallVocabulary.sentences_recover_observable`, `…_encode_observable`), for `L`.
* **Thinness**: Cantor antichains and thinness transfer along `code`
  (`hasCantorAntichainOn_image_code_iff`, `isThinOn_image_code_iff`), giving the spectrum and
  splits endpoints for `L` (`SmallVocabulary.isThinOn_of_countable_sentence_spectra`,
  `SmallVocabulary.isThinOn_of_countable_sentence_splits`, and the sentence-specific corollary).

Names coincide with the small-universe originals inside the `SmallVocabulary` namespace; the
originals are referred to fully qualified.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w x y

namespace FirstOrder.Language.SmallVocabulary

open MeasureTheory Set

variable (L : Language.{u, v}) [L.IsRelational] [Countable (Σ n, L.Relations n)]

/-! ### Truth sequences -/

/-- The lifted sentence list. -/
noncomputable def liftList (θ : ℕ → (lang L).Sentenceω) : ℕ → L.Sentenceω :=
  fun n => liftFormula L (θ n)

/-- **Truth sequences through the presentation.** -/
theorem sentenceTheory_code (θ : ℕ → (lang L).Sentenceω) (c : StructureSpace L) :
    sentenceTheory θ (code L c) = sentenceTheory (liftList L θ) c := by
  funext n
  exact decide_eq_decide.mpr (code_mem_modelsOf_iff L c (θ n))

theorem sentenceTheory_image_code (θ : ℕ → (lang L).Sentenceω) (C : Set (StructureSpace L)) :
    sentenceTheory θ '' (code L '' C) = sentenceTheory (liftList L θ) '' C := by
  rw [Set.image_image]
  exact Set.image_congr fun c _ => sentenceTheory_code L θ c

omit [Countable (Σ n, L.Relations n)] in
/-- Membership in `ModelsOf` is realization of the sentence in the decoded structure (the empty
valuation is unique).  A restatement, with `L` explicit, of the root
`FirstOrder.Language.mem_modelsOf_iff_realize` (`Descriptive/SatisfactionBorel.lean`). -/
theorem mem_modelsOf_iff_realize (c : StructureSpace L) (φ : L.Sentenceω) :
    c ∈ ModelsOf φ ↔ @Sentenceω.Realize L φ ℕ c.toStructure :=
  FirstOrder.Language.mem_modelsOf_iff_realize c φ

/-- **Equal truth sequences from agreement on the lifted sentences**: two codes whose decoded
structures satisfy the same lifted sentences have the same truth sequence along the list. -/
theorem sentenceTheory_code_eq_of_agree (θ : ℕ → (lang L).Sentenceω) (c d : StructureSpace L)
    (h : ∀ n, (@Sentenceω.Realize L (liftFormula L (θ n)) ℕ c.toStructure ↔
      @Sentenceω.Realize L (liftFormula L (θ n)) ℕ d.toStructure)) :
    sentenceTheory θ (code L c) = sentenceTheory θ (code L d) := by
  rw [sentenceTheory_code, sentenceTheory_code]
  funext n
  apply decide_eq_decide.mpr
  rw [mem_modelsOf_iff_realize, mem_modelsOf_iff_realize]
  exact h n

/-! ### Sets of codes -/

omit [L.IsRelational] in
theorem image_code_eq_preimage_decode (B : Set (StructureSpace L)) :
    code L '' B = decode L ⁻¹' B := by
  ext c
  constructor
  · rintro ⟨b, hb, rfl⟩
    show decode L (code L b) ∈ B
    rwa [decode_code]
  · intro h
    exact ⟨decode L c, h, code_decode L c⟩

omit [L.IsRelational] in
theorem measurableSet_image_code_iff (B : Set (StructureSpace L)) :
    MeasurableSet (code L '' B) ↔ MeasurableSet B := by
  rw [image_code_eq_preimage_decode]
  refine ⟨fun h => ?_, fun h => h.preimage (measurable_decode L)⟩
  have := h.preimage (measurable_code L)
  rwa [Set.preimage_preimage, show (fun c => decode L (code L c)) = id from funext (decode_code L),
    Set.preimage_id] at this

theorem isomorphismInvariant_image_code_iff (B : Set (StructureSpace L)) :
    IsomorphismInvariant (code L '' B) ↔ IsomorphismInvariant B := by
  constructor
  · intro h a b hab
    have := h (code L a) (code L b) ((iso_code_iff L a b).mpr hab)
    rwa [(code_injective L).mem_set_image, (code_injective L).mem_set_image] at this
  · intro h c d hcd
    rw [← code_decode L c, ← code_decode L d] at hcd ⊢
    rw [(code_injective L).mem_set_image, (code_injective L).mem_set_image]
    exact h _ _ ((iso_code_iff L _ _).mp hcd)

/-! ### López–Escobar and the relative pullbacks -/

/-- **López–Escobar for `L`.** -/
theorem lopezEscobar_iff {B : Set (StructureSpace L)} :
    (MeasurableSet B ∧ IsomorphismInvariant B) ↔ ∃ φ : L.Sentenceω, B = ModelsOf φ := by
  constructor
  · rintro ⟨hB, hinv⟩
    obtain ⟨ψ, hψ⟩ := FirstOrder.Language.lopezEscobar_iff.mp
      ⟨(measurableSet_image_code_iff L B).mpr hB,
          (isomorphismInvariant_image_code_iff L B).mpr hinv⟩
    refine ⟨liftFormula L ψ, ?_⟩
    rw [modelsOf_liftFormula, ← hψ, (code_injective L).preimage_image]
  · rintro ⟨φ, rfl⟩
    exact ⟨modelsOf_measurableSet φ, isomorphismInvariant_modelsOf φ⟩

/-- **Relative López–Escobar for `L`.** -/
theorem sentence_pullback_of_iso_compatible {X : Type x} [MeasurableSpace X]
    [StandardBorelSpace X] (f : X → StructureSpace L) (hf : Measurable f)
    (U : Set X) (hU : MeasurableSet U)
    (hiso : ∀ x y, (structureIsoSetoid L).r (f x) (f y) → (x ∈ U ↔ y ∈ U)) :
    ∃ θ : L.Sentenceω, ∀ x, f x ∈ ModelsOf θ ↔ x ∈ U := by
  obtain ⟨ψ, hψ⟩ := FirstOrder.Language.sentence_pullback_of_iso_compatible (code L ∘ f)
    ((measurable_code L).comp hf) U hU
    (fun x y h => hiso x y ((iso_code_iff L _ _).mp h))
  exact ⟨liftFormula L ψ, fun x => by rw [← code_mem_modelsOf_iff]; exact hψ x⟩

/-- **Pullback on an antichain for `L`.** -/
theorem sentence_pullback_on_antichain {X : Type x} [MeasurableSpace X]
    [StandardBorelSpace X] (f : X → StructureSpace L) (hf : Measurable f)
    (hanti : ∀ x y, x ≠ y → ¬ (structureIsoSetoid L).r (f x) (f y))
    (U : Set X) (hU : MeasurableSet U) :
    ∃ θ : L.Sentenceω, ∀ x, f x ∈ ModelsOf θ ↔ x ∈ U :=
  sentence_pullback_of_iso_compatible L f hf U hU fun x y h => by
    by_contra hne
    exact hanti x y (fun hxy => hne (hxy ▸ Iff.rfl)) h

/-! ### Cantor and observable recovery -/

/-- **Sentences recover the Cantor parameter, for `L`.** -/
theorem sentences_recover_cantor (f : (ℕ → Bool) → StructureSpace L) (hf : Measurable f)
    (hanti : ∀ x y, x ≠ y → ¬ (structureIsoSetoid L).r (f x) (f y)) :
    ∃ θ : ℕ → L.Sentenceω, ∀ x n, f x ∈ ModelsOf (θ n) ↔ x n = true := by
  obtain ⟨ψ, hψ⟩ := FirstOrder.Language.sentences_recover_cantor (code L ∘ f)
    ((measurable_code L).comp hf) (fun x y hxy h => hanti x y hxy ((iso_code_iff L _ _).mp h))
  exact ⟨liftList L ψ, fun x n => by
    show f x ∈ ModelsOf (liftFormula L (ψ n)) ↔ _
    rw [← code_mem_modelsOf_iff]; exact hψ x n⟩

/-- **Observable recovery for `L`.** -/
theorem sentences_recover_observable {X : Type x} [MeasurableSpace X] [StandardBorelSpace X]
    (f : X → StructureSpace L) (hf : Measurable f) (p : X → (ℕ → Bool)) (hp : Measurable p)
    (hiso : ∀ x y, (structureIsoSetoid L).r (f x) (f y) → p x = p y) :
    ∃ θ : ℕ → L.Sentenceω, ∀ x, sentenceTheory θ (f x) = p x := by
  obtain ⟨ψ, hψ⟩ := FirstOrder.Language.sentences_recover_observable (code L ∘ f)
    ((measurable_code L).comp hf) p hp (fun x y h => hiso x y ((iso_code_iff L _ _).mp h))
  exact ⟨liftList L ψ, fun x => by rw [← sentenceTheory_code]; exact hψ x⟩

/-- **Observable encoding for `L`.** -/
theorem sentences_encode_observable {X : Type x} {Y : Type y} [MeasurableSpace X]
    [StandardBorelSpace X]
    [MeasurableSpace Y] [MeasurableSpace.CountablySeparated Y]
    (f : X → StructureSpace L) (hf : Measurable f) (p : X → Y) (hp : Measurable p)
    (hiso : ∀ x y, (structureIsoSetoid L).r (f x) (f y) → p x = p y) :
    ∃ (e : Y → (ℕ → Bool)) (θ : ℕ → L.Sentenceω),
      Measurable e ∧ Function.Injective e ∧ ∀ x, sentenceTheory θ (f x) = e (p x) := by
  obtain ⟨e, ψ, he, hi, hψ⟩ := FirstOrder.Language.sentences_encode_observable (code L ∘ f)
    ((measurable_code L).comp hf) p hp (fun x y h => hiso x y ((iso_code_iff L _ _).mp h))
  exact ⟨e, liftList L ψ, he, hi, fun x => by rw [← sentenceTheory_code]; exact hψ x⟩

/-! ### Thinness -/

/-- Cantor antichains transfer along `code` in both directions. -/
theorem hasCantorAntichainOn_image_code_iff (C : Set (StructureSpace L)) :
    HasCantorAntichainOn (structureIsoSetoid (lang L)) (code L '' C) ↔
      HasCantorAntichainOn (structureIsoSetoid L) C := by
  constructor
  · rintro ⟨f, hf, hC, hanti⟩
    refine ⟨decode L ∘ f, (continuous_decode L).comp hf, fun x => ?_, fun x y hxy h => ?_⟩
    · obtain ⟨c, hc, hcx⟩ := hC x
      show decode L (f x) ∈ C
      rw [← hcx, decode_code]; exact hc
    · apply hanti x y hxy
      have := (iso_code_iff L _ _).mpr h
      rwa [Function.comp_apply, Function.comp_apply, code_decode, code_decode] at this
  · rintro ⟨f, hf, hC, hanti⟩
    exact ⟨code L ∘ f, (continuous_code L).comp hf, fun x => ⟨f x, hC x, rfl⟩,
      fun x y hxy h => hanti x y hxy ((iso_code_iff L _ _).mp h)⟩

/-- **Thinness transfers along `code`** in both directions. -/
theorem isThinOn_image_code_iff (C : Set (StructureSpace L)) :
    IsThinOn (structureIsoSetoid (lang L)) (code L '' C) ↔ IsThinOn (structureIsoSetoid L) C := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable (StructureSpace L)
  let := TopologicalSpace.upgradeIsCompletelyMetrizable (StructureSpace (lang L))
  constructor
  · intro h
    exact IsThinOn.of_no_cantorAntichain fun hc =>
      h.no_cantorAntichain ((hasCantorAntichainOn_image_code_iff L C).mpr hc)
  · intro h
    exact IsThinOn.of_no_cantorAntichain fun hc =>
      h.no_cantorAntichain ((hasCantorAntichainOn_image_code_iff L C).mp hc)

/-- **Countable sentence spectra give thinness, for `L`.** -/
theorem isThinOn_of_countable_sentence_spectra (C : Set (StructureSpace L))
    (hsmall : ∀ θ : ℕ → L.Sentenceω, (sentenceTheory θ '' C).Countable) :
    IsThinOn (structureIsoSetoid L) C := by
  rw [← isThinOn_image_code_iff]
  refine FirstOrder.Language.isThinOn_of_countable_sentence_spectra _ fun θ => ?_
  rw [sentenceTheory_image_code]
  exact hsmall _

/-- **Thinness from single-sentence splits, for `L`.** -/
theorem isThinOn_of_countable_sentence_splits (C : Set (StructureSpace L)) {Q : Type w}
    (classOf : C → Q) (truth : L.Sentenceω → Q → Prop)
    (htruth : ∀ θ c, truth θ (classOf c) ↔ c.1 ∈ ModelsOf θ)
    (hsplit : ∀ θ, ({q | truth θ q} : Set Q).Countable ∨
      ({q | ¬ truth θ q} : Set Q).Countable) :
    IsThinOn (structureIsoSetoid L) C :=
  isThinOn_of_countable_sentence_spectra L C
    (FirstOrder.Language.countable_sentenceTheory_image_of_splits C classOf truth htruth hsplit)

/-- The sentence-specific corollary for `L`. -/
theorem isThinOnNatModels_of_countable_sentence_splits (φ : L.Sentenceω) {Q : Type w}
    (classOf : ModelsOf φ → Q) (truth : L.Sentenceω → Q → Prop)
    (htruth : ∀ θ c, truth θ (classOf c) ↔ c.1 ∈ ModelsOf θ)
    (hsplit : ∀ θ, ({q | truth θ q} : Set Q).Countable ∨
      ({q | ¬ truth θ q} : Set Q).Countable) :
    φ.IsThinOnNatModels :=
  isThinOn_of_countable_sentence_splits L (ModelsOf φ) classOf truth htruth hsplit

end FirstOrder.Language.SmallVocabulary

end

end _Consolidated_006

-- Source: InfinitaryLogic.Descriptive.ScottDefinability
section _Consolidated_007

/-!
# Scott isolation and countable/cocountable definability on a presentation

For a presentation `truth : L.Sentenceω → Q → Prop` of a family of isomorphism classes:

* `IsolatedPresentation truth`: every value of `Q` is picked out by one sentence.
* **Abstract layer** (no relationality or signature countability): from isolation and the closure
  of `truth` under countable disjunction and falsum, every countable set of presentation values
  is sentence-definable (`exists_sentence_of_countable`, the empty and finite cases included);
  with negation and single-sentence splits, the sentence-definable sets are exactly the countable
  and the cocountable ones (`sentence_definable_iff`).
* **Presentation layer**: for a surjective `classOf : X → Q` with `truth` actual satisfaction of
  the codes (`htruth`), the closure conditions hold (`truth_esup_of_presentation`,
  `not_truth_falsum_of_presentation`, `truth_not_of_presentation`), and when isomorphic codes have
  equal presentation values, the presentation is isolated by Scott sentences
  (`isolatedPresentation_of_surjective`): the Scott sentence of `ℕ` under the decoded structure of a
  representative isolates its class.  No reverse-isomorphism premise, no measurable structure on
  `Q`, no Borelness of the family.  The corollaries `exists_sentence_of_countable_of_presentation`
  and `sentence_definable_iff_of_presentation` assemble the two layers.
* **Strict stage bounds** (abstract layer): on an isolated presentation, the isolating sentences
  have countable quantifier rank (`IsolatedPresentation.exists_qrank_lt_omega1`, from
  `Sentenceω.qrank_lt_omega1`), so antitone domains of presentation values that are nonsingleton
  and agree on every sentence of quantifier rank at most `η` at every countable `η` bound every
  value's stages strictly by a countable ordinal
  (`IsolatedPresentation.exists_countable_strict_stage_bound`, the instance of
  `InfinitaryLogic.exists_countable_strict_stage_bound_of_isolation` in `OrdinalCountability`).

## Strict stage bounds: what is and is not claimed

* The bound is the quantifier rank of *some* isolating sentence.  It is not identified with an
  internal Scott rank, nor with the stabilization ordinal of a representative, and it is not an
  attained stage (attainment is `exists_greatest_stage_lt_omega1` in `OrdinalUtil`, under further
  closure hypotheses).
* Agreement at stage `η` is for sentences of quantifier rank **at most** `η`, the convention of
  `EquivQRω`; exclusion is at the isolating sentence's own rank.
* Nonsingletonness of the domains is essential, and no countability of exceptional classes is
  assumed.  The hypotheses force the presentation type to be uncountable, so the bound applies
  to a countable presentation only vacuously.
* **Where Scott theory enters.**  Only through `IsolatedPresentation`.  The generic layer in
  `OrdinalCountability` mentions no logic: its proofs use no `FirstOrder` constant.  The wrapper
  over an abstract `IsolatedPresentation` adds only the syntactic fact
  `Sentenceω.qrank_lt_omega1`: its proof uses no Scott, Karp or back-and-forth constant, although
  this module imports them.  A consumer that obtains isolation from
  `isolatedPresentation_of_surjective` does reach `scottSentence_characterizes` and the Karp
  theory in its proof.
* Isolation concerns the given presentation, a space of isomorphism classes of countable codes;
  a Scott sentence is not claimed to isolate a structure among arbitrary uncountable ones.

The strict stage bounds were offered for upstreaming by a consumer of this library.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w x

namespace FirstOrder.Language

open Set

/-! ### The abstract layer -/

section Abstract

variable {L : Language.{u, v}} {Q : Type w}

/-- A presentation is **Scott-isolated**: every value is picked out by one sentence. -/
def IsolatedPresentation (truth : L.Sentenceω → Q → Prop) : Prop :=
  ∀ q, ∃ σ : L.Sentenceω, ∀ s, truth σ s ↔ s = q

/-- **Countable sets are sentence-definable** on an isolated presentation closed under countable
disjunction and falsum.  The empty set is defined by falsum; a nonempty countable set is the
range of
a sequence, and the countable disjunction of the isolating sentences defines it (finite sets are
ranges with repetition). -/
theorem exists_sentence_of_countable {truth : L.Sentenceω → Q → Prop}
    (hisol : IsolatedPresentation truth)
    (hesup : ∀ (φs : ℕ → L.Sentenceω) q,
      truth (BoundedFormulaω.esup φs) q ↔ ∃ n, truth (φs n) q)
    (hbot : ∀ q, ¬ truth BoundedFormulaω.falsum q) {S : Set Q} (hS : S.Countable) :
    ∃ φ : L.Sentenceω, ∀ q, truth φ q ↔ q ∈ S := by
  choose σ hσ using hisol
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨BoundedFormulaω.falsum, fun q => ⟨fun h => (hbot q h).elim, fun h => h.elim⟩⟩
  · obtain ⟨g, rfl⟩ := hS.exists_eq_range hne
    refine ⟨BoundedFormulaω.esup fun n => σ (g n), fun q => ?_⟩
    rw [hesup]
    constructor
    · rintro ⟨n, hn⟩
      exact ⟨n, ((hσ (g n) q).mp hn).symm⟩
    · rintro ⟨n, rfl⟩
      exact ⟨n, (hσ (g n) (g n)).mpr rfl⟩

/-- **Sentence-definable sets are exactly the countable and the cocountable ones** on an isolated
presentation closed under countable disjunction, falsum, and negation, with single-sentence
splits. -/
theorem sentence_definable_iff {truth : L.Sentenceω → Q → Prop}
    (hisol : IsolatedPresentation truth)
    (hesup : ∀ (φs : ℕ → L.Sentenceω) q,
      truth (BoundedFormulaω.esup φs) q ↔ ∃ n, truth (φs n) q)
    (hbot : ∀ q, ¬ truth BoundedFormulaω.falsum q)
    (hnot : ∀ φ q, truth φ.not q ↔ ¬ truth φ q)
    (hsplit : ∀ φ, ({q | truth φ q} : Set Q).Countable ∨ ({q | ¬ truth φ q} : Set Q).Countable)
    (S : Set Q) :
    (∃ φ : L.Sentenceω, ∀ q, truth φ q ↔ q ∈ S) ↔ S.Countable ∨ Sᶜ.Countable := by
  constructor
  · rintro ⟨φ, hφ⟩
    have hS : S = {q | truth φ q} := Set.ext fun q => (hφ q).symm
    have hSc : Sᶜ = {q | ¬ truth φ q} := Set.ext fun q => not_congr (hφ q).symm
    rcases hsplit φ with h | h
    · exact Or.inl (hS ▸ h)
    · exact Or.inr (hSc ▸ h)
  · rintro (h | h)
    · exact exists_sentence_of_countable hisol hesup hbot h
    · obtain ⟨φ, hφ⟩ := exists_sentence_of_countable hisol hesup hbot h
      exact ⟨φ.not, fun q => by rw [hnot, hφ, Set.mem_compl_iff, not_not]⟩

/-- **Isolating sentences have countable quantifier rank**: on an isolated presentation every
value is isolated by a sentence of rank below `ω₁` (every `Lω₁ω` sentence has countable rank,
`Sentenceω.qrank_lt_omega1`).  The `hisolate` premise of
`InfinitaryLogic.exists_countable_strict_stage_bound_of_isolation`. -/
theorem IsolatedPresentation.exists_qrank_lt_omega1 {truth : L.Sentenceω → Q → Prop}
    (hisol : IsolatedPresentation truth) (q : Q) :
    ∃ σ : L.Sentenceω, σ.qrank < Ordinal.omega 1 ∧ ∀ s, truth σ s ↔ s = q :=
  let ⟨σ, hσ⟩ := hisol q
  ⟨σ, Sentenceω.qrank_lt_omega1 σ, hσ⟩

/-- **Strict stage bounds on an isolated presentation.**  Antitone domains `D` of presentation
values that are nonsingleton below `ω₁` and agree, at every countable `η`, on every sentence of
quantifier rank at most `η`, bound the stages of every value `q` strictly by a countable ordinal
`θ`, the quantifier rank of a sentence isolating `q`.  The bound covers every stage, countable or
not.  It is not an internal Scott rank and not an attained stage; the hypotheses force `Q` to be
uncountable.  Scott theory enters only through `hisol`. -/
theorem IsolatedPresentation.exists_countable_strict_stage_bound
    {truth : L.Sentenceω → Q → Prop} (hisol : IsolatedPresentation truth)
    (D : Ordinal.{0} → Set Q) (hanti : Antitone D)
    (huniform : ∀ η, η < Ordinal.omega 1 → ∀ φ : L.Sentenceω, φ.qrank ≤ η →
      ∀ ⦃x y⦄, x ∈ D η → y ∈ D η → (truth φ x ↔ truth φ y))
    (htwo : ∀ η, η < Ordinal.omega 1 → (D η).Nontrivial) (q : Q) :
    ∃ θ, θ < Ordinal.omega 1 ∧ ∀ η, q ∈ D η → η < θ :=
  InfinitaryLogic.exists_countable_strict_stage_bound_of_isolation truth (fun φ ↦ φ.qrank) D hanti
    huniform htwo hisol.exists_qrank_lt_omega1 q

end Abstract

/-! ### The presentation layer -/

section Presentation

variable {L : Language.{u, v}} [L.IsRelational] {X : Type x} {Q : Type w}

/-- Countable disjunction on a presentation with actual satisfaction. -/
theorem truth_esup_of_presentation (codes : X → StructureSpace L) (classOf : X → Q)
    (honto : Function.Surjective classOf) (truth : L.Sentenceω → Q → Prop)
    (htruth : ∀ φ x, truth φ (classOf x) ↔ codes x ∈ ModelsOf φ)
    (φs : ℕ → L.Sentenceω) (q : Q) :
    truth (BoundedFormulaω.esup φs) q ↔ ∃ n, truth (φs n) q := by
  obtain ⟨x, rfl⟩ := honto q
  simp only [htruth]
  change @BoundedFormulaω.Realize L ℕ (codes x).toStructure Empty 0 (BoundedFormulaω.esup φs)
      Empty.elim Fin.elim0 ↔ ∃ n, @BoundedFormulaω.Realize L ℕ (codes x).toStructure Empty 0 (φs n)
      Empty.elim Fin.elim0
  exact @BoundedFormulaω.realize_esup L ℕ (codes x).toStructure Empty 0 Empty.elim Fin.elim0 ℕ _ φs

/-- Falsum on a presentation with actual satisfaction. -/
theorem not_truth_falsum_of_presentation (codes : X → StructureSpace L) (classOf : X → Q)
    (honto : Function.Surjective classOf) (truth : L.Sentenceω → Q → Prop)
    (htruth : ∀ φ x, truth φ (classOf x) ↔ codes x ∈ ModelsOf φ) (q : Q) :
    ¬ truth BoundedFormulaω.falsum q := by
  obtain ⟨x, rfl⟩ := honto q
  rw [htruth]
  exact fun h => h

/-- Negation on a presentation with actual satisfaction. -/
theorem truth_not_of_presentation (codes : X → StructureSpace L) (classOf : X → Q)
    (honto : Function.Surjective classOf) (truth : L.Sentenceω → Q → Prop)
    (htruth : ∀ φ x, truth φ (classOf x) ↔ codes x ∈ ModelsOf φ) (φ : L.Sentenceω) (q : Q) :
    truth φ.not q ↔ ¬ truth φ q := by
  obtain ⟨x, rfl⟩ := honto q
  simp only [htruth]
  change @BoundedFormulaω.Realize L ℕ (codes x).toStructure Empty 0 φ.not Empty.elim Fin.elim0 ↔
    ¬ @BoundedFormulaω.Realize L ℕ (codes x).toStructure Empty 0 φ Empty.elim Fin.elim0
  exact @BoundedFormulaω.realize_not L ℕ (codes x).toStructure Empty 0 Empty.elim Fin.elim0 φ

variable [Countable (Σ l, L.Relations l)]

/-- **Isolation from a surjective, satisfaction-compatible, isomorphism-preserving presentation.**
The isolating sentence of the class of `x` is the Scott sentence of `ℕ` under the decoded structure
of `codes x`.  No reverse-isomorphism premise is used. -/
theorem isolatedPresentation_of_surjective (codes : X → StructureSpace L) (classOf : X → Q)
    (honto : Function.Surjective classOf)
    (hiso : ∀ x y, (structureIsoSetoid L).r (codes x) (codes y) → classOf x = classOf y)
    (truth : L.Sentenceω → Q → Prop)
    (htruth : ∀ φ x, truth φ (classOf x) ↔ codes x ∈ ModelsOf φ) :
    IsolatedPresentation truth := by
  intro q
  obtain ⟨x, rfl⟩ := honto q
  refine ⟨(@scottSentence L _ ℕ (codes x).toStructure _).toSentenceω, fun s => ⟨fun h => ?_,
    fun h => ?_⟩⟩
  · obtain ⟨y, rfl⟩ := honto s
    rw [htruth, SmallVocabulary.mem_modelsOf_iff_realize,
      ← Formulaω.realize_as_sentence_iff_toSentenceω] at h
    exact (hiso x y (@scottSentence_realizes_implies_equiv L _ _ ℕ (codes x).toStructure _
      ℕ (codes y).toStructure _ h)).symm
  · rw [h, htruth, SmallVocabulary.mem_modelsOf_iff_realize,
      ← Formulaω.realize_as_sentence_iff_toSentenceω]
    exact @scottSentence_self L _ _ ℕ (codes x).toStructure _

/-- Countable sets of presentation values are sentence-definable, from the presentation data. -/
theorem exists_sentence_of_countable_of_presentation (codes : X → StructureSpace L)
    (classOf : X → Q) (honto : Function.Surjective classOf)
    (hiso : ∀ x y, (structureIsoSetoid L).r (codes x) (codes y) → classOf x = classOf y)
    (truth : L.Sentenceω → Q → Prop)
    (htruth : ∀ φ x, truth φ (classOf x) ↔ codes x ∈ ModelsOf φ)
    {S : Set Q} (hS : S.Countable) : ∃ φ : L.Sentenceω, ∀ q, truth φ q ↔ q ∈ S :=
  exists_sentence_of_countable (isolatedPresentation_of_surjective codes classOf honto hiso truth
    htruth) (truth_esup_of_presentation codes classOf honto truth htruth)
    (not_truth_falsum_of_presentation codes classOf honto truth htruth) hS

/-- The countable-or-cocountable characterization, from the presentation data and single-sentence
splits. -/
theorem sentence_definable_iff_of_presentation (codes : X → StructureSpace L)
    (classOf : X → Q) (honto : Function.Surjective classOf)
    (hiso : ∀ x y, (structureIsoSetoid L).r (codes x) (codes y) → classOf x = classOf y)
    (truth : L.Sentenceω → Q → Prop)
    (htruth : ∀ φ x, truth φ (classOf x) ↔ codes x ∈ ModelsOf φ)
    (hsplit : ∀ φ, ({q | truth φ q} : Set Q).Countable ∨ ({q | ¬ truth φ q} : Set Q).Countable)
    (S : Set Q) :
    (∃ φ : L.Sentenceω, ∀ q, truth φ q ↔ q ∈ S) ↔ S.Countable ∨ Sᶜ.Countable :=
  sentence_definable_iff (isolatedPresentation_of_surjective codes classOf honto hiso truth htruth)
    (truth_esup_of_presentation codes classOf honto truth htruth)
    (not_truth_falsum_of_presentation codes classOf honto truth htruth)
    (truth_not_of_presentation codes classOf honto truth htruth) hsplit S

end Presentation

end FirstOrder.Language

end

end _Consolidated_007
