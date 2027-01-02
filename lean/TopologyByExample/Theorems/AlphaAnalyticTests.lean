/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTests
public import TopologyByExample.Theorems.AlphaPositiveTests
public import TopologyByExample.Vendor.TallIdealPart01
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Two analytic criteria for countable control of convergence

Enumerate the support by f. Either an analytic description of the
converging sets or an analytic family of tests detecting them suffices.
In both cases α₂ yields a single countable family of tests for the whole
support. The ambient space is arbitrary.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} {J : Set (Set ℕ)}

namespace Tests

/-- Analytic codes give a Polish parameter space with open membership. -/
theorem analytic_family (f : ℕ → X) (ha : AnalyticSet (codes J)) :
    ∃ (P : Type) (_ : TopologicalSpace P) (_ : PolishSpace P) (B : P → Set X),
      (∀ z, IsOpen {p | z ∈ B p}) ∧ range B = (Set.image f) '' J := by
  classical
  obtain ⟨P, t, hp, g, hg, he⟩ := analyticSet_iff_exists_polishSpace_range.mp ha
  let B (p) := f '' decode (g p)
  refine ⟨P, t, hp, B, fun z ↦ ?_, ?_⟩
  · refine isOpen_iff_forall_mem_open.mpr ?_
    rintro p ⟨i, hi, rfl⟩
    have ho : IsOpen {q | g q i = true} :=
      (isOpen_discrete ({true} : Set Bool)).preimage ((continuous_apply i).comp hg)
    exact ⟨_, fun q hq ↦ ⟨i, hq, rfl⟩, ho, hi⟩
  ext S
  constructor
  · rintro ⟨p, rfl⟩
    have hm : g p ∈ TallIdeal.codes J := he ▸ mem_range_self p
    exact ⟨decode (g p), hm, rfl⟩
  rintro ⟨I, hi, rfl⟩
  let w (i : ℕ) := decide (i ∈ I)
  have hw : decode w = I := by
    ext i
    simp only [decode, mem_ofPred, w, decide_eq_true_eq]
  have hm : w ∈ TallIdeal.codes J := show decode w ∈ J from hw.symm ▸ hi
  obtain ⟨p, hp⟩ := he.symm.subset hm
  exact ⟨p, congrArg (Set.image f) ((congrArg decode hp).trans hw)⟩

end Tests

variable [TopologicalSpace X] {x : X} {f : ℕ → X}

/-- The positive code on a countable support. -/
def convergingFamily (x : X) (f : ℕ → X) : Set (Set ℕ) :=
  {I | Converges x (f '' I)}

/-- The negative code obtained by taking all traces missing a neighbourhood. -/
def avoidingFamily (x : X) (f : ℕ → X) : Set (Set ℕ) :=
  {I | ∃ U ∈ 𝓝 x, ∀ i ∈ I, f i ∉ U}

/-- The negative code detects convergence even if the enumeration repeats. -/
theorem testedBy_avoidingFamily (x : X) (f : ℕ → X) :
    TestedBy x (range f) (fun I : avoidingFamily x f ↦ f '' I.val) := by
  intro A ha
  constructor
  · rintro h ⟨I, U, hu, hi⟩
    refine (h U hu).subset ?_
    rintro _ ⟨hz, i, hm, rfl⟩
    exact ⟨hz, hi i hm⟩
  intro h U hu
  let I := {i | f i ∉ U}
  have hi : I ∈ avoidingFamily x f := ⟨U, hu, fun _ h ↦ h⟩
  refine (h ⟨I, hi⟩).subset fun z hz ↦ ⟨hz.1, ?_⟩
  obtain ⟨i, rfl⟩ := ha hz.1
  exact ⟨i, hz.2, rfl⟩

/-- Parametrize analytic tests by a Polish space. -/
theorem Tests.negative_family
    (ht : TestedBy x (range f) (fun I : J ↦ f '' I.val))
    (ha : AnalyticSet (codes J)) :
    ∃ (P : Type) (_ : TopologicalSpace P) (_ : PolishSpace P) (B : P → Set X),
      (∀ z, IsOpen {p | z ∈ B p}) ∧ TestedBy x (range f) B := by
  obtain ⟨P, t, hp, B, ho, he⟩ := Tests.analytic_family f ha
  have hb : TestedBy x (range f) B := by
    intro A hA
    rw [ht A hA]
    constructor
    · intro g p
      obtain ⟨I, hi, he⟩ := he.subset (mem_range_self p)
      rw [← he]
      exact g ⟨I, hi⟩
    intro g I
    obtain ⟨p, hp⟩ := he.symm.subset (mem_image_of_mem (Set.image f) I.property)
    change (A ∩ (f '' I.val)).Finite
    rw [← hp]
    exact g p
  exact ⟨P, t, hp, B, ho, hb⟩

/-- A Polish parametrization of a cofinal family of converging sets. -/
theorem Tests.positive_family (ha : AnalyticSet (codes (convergingFamily x f))) :
    ∃ (P : Type) (_ : TopologicalSpace P) (_ : PolishSpace P) (B : P → Set X),
      (∀ z, IsOpen {p | z ∈ B p}) ∧ (∀ p, Converges x (B p)) ∧
      ∀ A ⊆ range f, Converges x A → ∃ p, A ⊆ B p := by
  obtain ⟨P, t, hp, B, ho, he⟩ := Tests.analytic_family f ha
  refine ⟨P, t, hp, B, ho, fun p ↦ ?_, fun A hA hl ↦ ?_⟩
  · obtain ⟨I, hi, he⟩ := he.subset (mem_range_self p)
    rw [← he]
    exact hi
  have him := image_preimage_eq_of_subset hA
  have hm : f ⁻¹' A ∈ convergingFamily x f := show Converges x (f '' (f ⁻¹' A)) from him.symm ▸ hl
  obtain ⟨p, hp⟩ := he.symm.subset ⟨_, hm, him⟩
  exact ⟨p, hp.symm.subset⟩

/-- Any analytic family of tests detecting convergence suffices.
The family may be much smaller than all neighbourhood complements. -/
theorem SelectsOn.countablyTested_of_analytic_tests (h : SelectsOn .two x (range f))
    (ht : TestedBy x (range f) (fun I : J ↦ f '' I.val))
    (ha : AnalyticSet (codes J)) : CountablyTested x (range f) := by
  obtain ⟨P, t, hp, B, ho, hb⟩ := Tests.negative_family ht ha
  exact h.countablyTested_of_tests (fun K hk ↦ by
    have : PolishSpace K := hk.polishSpace
    infer_instance) hb (fun z _ ↦ ho z)

/-- Analyticity of the converging family itself also suffices. -/
theorem SelectsOn.countablyTested_of_analytic_convergence (h : SelectsOn .two x (range f))
    (ha : AnalyticSet (codes (convergingFamily x f))) : CountablyTested x (range f) := by
  obtain ⟨P, t, hp, B, ho, hb, hc⟩ := Tests.positive_family ha
  exact h.countablyTested_of_positive (fun K hk ↦ by
    have : PolishSpace K := hk.polishSpace
    infer_instance) (B := B) (fun z _ ↦ ho z) hb (fun A hA _ hl ↦ hc A hA hl)

/-- Either positive or negative analytic data turns α₂ into countable control. -/
theorem SelectsOn.countablyTested_of_analytic (h : SelectsOn .two x (range f))
    (ha : AnalyticSet (codes (convergingFamily x f)) ∨
      AnalyticSet (codes (avoidingFamily x f))) : CountablyTested x (range f) :=
  ha.elim h.countablyTested_of_analytic_convergence
    (h.countablyTested_of_analytic_tests (testedBy_avoidingFamily x f))

/-- The choice of positive or negative code can vary between supports. -/
theorem Selects.one_of_analytic (h : Selects .two x)
    (ha : ∀ f : ℕ → X, Function.Injective f →
      AnalyticSet (codes (convergingFamily x f)) ∨ AnalyticSet (codes (avoidingFamily x f))) :
    Selects .one x := by
  refine one_of_countablyTested fun D hc ↦ ?_
  rcases D.finite_or_infinite with hf | hi
  · exact ⟨fun _ ↦ ∅, fun _ hs ↦ ⟨fun _ _ ↦ finite_empty.subset inter_subset_right,
      fun _ _ _ ↦ (hf.subset hs).sdiff⟩⟩
  have : Countable D := hc.to_subtype
  have : Infinite D := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ D) := nonempty_equiv_of_countable
  let f : ℕ → X := fun n ↦ e n
  have hin : Function.Injective f := Subtype.val_injective.comp e.injective
  exact ((h.on _).countablyTested_of_analytic (ha f hin)).mono fun z hz ↦
    ⟨e.symm ⟨z, hz⟩, congrArg Subtype.val (e.apply_symm_apply ⟨z, hz⟩)⟩

end TopologyByExample.Alpha
