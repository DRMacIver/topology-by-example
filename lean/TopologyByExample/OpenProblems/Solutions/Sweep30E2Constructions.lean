/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Separation

/-!
# Shared constructions and lemmas for Sweep30 E2

This module provides seven constructions and lemmas closing the non-wedge rows of Sweep30 E2:

1. `PointedTail A x₀ B`: attaches a space `B` above a closed point `x₀ : A`, with open sets `U`
   having `inl ⁻¹' U` open in `A`, `inr ⁻¹' U` open in `B`, and `(∃ b, inr b ∈ U) → inl x₀ ∈ U`.
2. Properties of `ℕ → LeftRay` (ultraconnected, sequentially compact, locally path connected, not
   weakly locally compact) and `CofiniteTopology ℕ` (sequentially compact, not LPC).
3. Local path connectedness of `ConnectedEberleinComb.Space`.
4. Local connectedness of `CompactHausdorff.ClosedQuotient` (and `HellyModDoubleArrow.Space`).
5. Failure of complete normality for `DoubleArrow × DoubleArrow`.
6. `SigmaUnitInterval`: the `Σ`-product `{f : OmegaOne → unitInterval | {α | f α ≠ 0}.Countable}`,
   which is `T₁`, locally connected, sequentially compact, and not weakly locally compact.
7. `ContinuumCubePunctured`: `ContinuumCube \ {0}`, which is `T₃.₅`, weakly locally compact,
   locally path connected, separable, and not normal (via Jones's lemma).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval Cardinal

namespace TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

open TopologyByExample

/-! ### 1. Pointed tail attachment `PointedTail A x₀ B` -/

/-- Attaching `B` above a basepoint `x₀ : A` so that open sets meeting `B` must contain `inl x₀`. -/
def PointedTail (A : Type*) (_x₀ : A) (B : Type*) : Type _ := A ⊕ B

namespace PointedTail

variable {A B : Type*} {x₀ : A}

/-- Inclusion of `A` into `PointedTail A x₀ B`. -/
def inl (a : A) : PointedTail A x₀ B := Sum.inl a

/-- Inclusion of `B` into `PointedTail A x₀ B`. -/
def inr (b : B) : PointedTail A x₀ B := Sum.inr b

/-- Retraction collapsing `B` onto `x₀`. -/
def retract : PointedTail A x₀ B → A
  | Sum.inl a => a
  | Sum.inr _ => x₀

/-- `inl` is injective. -/
theorem inl_injective : Injective (inl (x₀ := x₀) (B := B)) := Sum.inl_injective

/-- `inr` is injective. -/
theorem inr_injective : Injective (inr (x₀ := x₀) (B := B)) := Sum.inr_injective

/-- `inl` and `inr` have disjoint ranges. -/
theorem inl_ne_inr (a : A) (b : B) : (inl a : PointedTail A x₀ B) ≠ inr b := Sum.inl_ne_inr

/-- `retract` is left inverse to `inl`. -/
@[simp] theorem retract_inl (a : A) : retract (x₀ := x₀) (B := B) (inl a) = a := rfl

/-- `retract` sends every `inr b` to `x₀`. -/
@[simp] theorem retract_inr (b : B) : retract (x₀ := x₀) (B := B) (inr b) = x₀ := rfl

/-- `retract` is surjective. -/
theorem retract_surjective : Surjective (retract (x₀ := x₀) (B := B)) :=
  fun a ↦ ⟨inl a, rfl⟩

/-- `PointedTail A x₀ B` is nonempty whenever `A` has `x₀`. -/
instance instNonempty : Nonempty (PointedTail A x₀ B) := ⟨inl x₀⟩

variable [TopologicalSpace A] [TopologicalSpace B]

/-- Open-set predicate for `PointedTail A x₀ B`. -/
def IsOpenSet (U : Set (PointedTail A x₀ B)) : Prop :=
  IsOpen (inl ⁻¹' U) ∧ IsOpen (inr ⁻¹' U) ∧ ((∃ b : B, inr b ∈ U) → inl x₀ ∈ U)

instance instTopologicalSpace : TopologicalSpace (PointedTail A x₀ B) where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ ↦ trivial⟩
  isOpen_inter U V hU hV :=
    ⟨hU.1.inter hV.1, hU.2.1.inter hV.2.1,
      fun ⟨b, hbU, hbV⟩ ↦ ⟨hU.2.2 ⟨b, hbU⟩, hV.2.2 ⟨b, hbV⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, fun ⟨b, hb⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).2.1
    · obtain ⟨U, hU, hbU⟩ := mem_sUnion.1 hb
      exact mem_sUnion.2 ⟨U, hU, (hS U hU).2.2 ⟨b, hbU⟩⟩

/-- Characterisation of open sets in `PointedTail A x₀ B`. -/
theorem isOpen_iff {U : Set (PointedTail A x₀ B)} : IsOpen U ↔ IsOpenSet U := Iff.rfl

/-- `inl` is continuous. -/
theorem continuous_inl : Continuous (inl : A → PointedTail A x₀ B) :=
  continuous_def.2 fun _ hU ↦ hU.1

/-- `inr` is continuous. -/
theorem continuous_inr : Continuous (inr : B → PointedTail A x₀ B) :=
  continuous_def.2 fun _ hU ↦ hU.2.1

/-- `inl` is an open embedding. -/
theorem isOpenEmbedding_inl : IsOpenEmbedding (inl : A → PointedTail A x₀ B) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_inl inl_injective
    fun U hU ↦ ⟨?_, ?_, ?_⟩
  · rwa [preimage_image_eq U inl_injective]
  · convert isOpen_empty
    ext b
    simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
    intro a _
    exact inl_ne_inr a b
  · rintro ⟨b, a, -, h⟩
    exact (inl_ne_inr a b h).elim

/-- `inr` is a closed embedding. -/
theorem isClosedEmbedding_inr : IsClosedEmbedding (inr : B → PointedTail A x₀ B) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_inr inr_injective
    fun F hF ↦ ?_
  rw [← isOpen_compl_iff]
  refine ⟨?_, ?_, fun _ ↦ ?_⟩
  · convert isOpen_univ
    ext a
    simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true, not_exists, not_and]
    intro b _
    exact (inl_ne_inr a b).symm
  · convert hF.isOpen_compl
    ext b
    simp only [mem_preimage, mem_compl_iff, mem_image]
    constructor
    · intro h hbF
      exact h ⟨b, hbF, rfl⟩
    · rintro hb ⟨b', hb'F, hEq⟩
      exact hb (inr_injective hEq ▸ hb'F)
  · rintro ⟨b, -, h⟩
    exact inl_ne_inr x₀ b h.symm

/-- `retract` is continuous. -/
theorem continuous_retract : Continuous (retract (x₀ := x₀) (B := B)) := by
  rw [continuous_def]
  intro W hW
  refine ⟨?_, ?_, fun ⟨b, hb⟩ ↦ ?_⟩
  · exact hW
  · by_cases hx₀ : x₀ ∈ W
    · convert isOpen_univ
      ext b
      exact iff_true_intro hx₀
    · convert isOpen_empty
      ext b
      exact iff_false_intro hx₀
  · exact hb

/-- `inl x₀` specializes to every point `inr b`. -/
theorem specializes_inl_inr (b : B) : (inl x₀ : PointedTail A x₀ B) ⤳ inr b := by
  rw [specializes_iff_forall_open]
  intro U hU hbU
  exact hU.2.2 ⟨b, hbU⟩

/-- If `U ⊆ A` is open with `x₀ ∈ U` and `V ⊆ B` is open, then `inl '' U ∪ inr '' V` is open. -/
theorem isOpen_union_image {U : Set A} {V : Set B} (hU : IsOpen U) (hV : IsOpen V)
    (hx₀ : x₀ ∈ U) : IsOpen (inl '' U ∪ inr '' V : Set (PointedTail A x₀ B)) := by
  refine ⟨?_, ?_, fun _ ↦ Or.inl ⟨x₀, hx₀, rfl⟩⟩
  · convert hU
    ext a
    simp only [mem_preimage, mem_union, mem_image]
    constructor
    · rintro (⟨a', ha', hEq⟩ | ⟨b, -, hEq⟩)
      · exact inl_injective hEq ▸ ha'
      · exact (inl_ne_inr a b hEq.symm).elim
    · exact fun ha ↦ Or.inl ⟨a, ha, rfl⟩
  · convert hV
    ext b
    simp only [mem_preimage, mem_union, mem_image]
    constructor
    · rintro (⟨a, -, hEq⟩ | ⟨b', hb', hEq⟩)
      · exact (inl_ne_inr a b hEq).elim
      · exact inr_injective hEq ▸ hb'
    · exact fun hb ↦ Or.inr ⟨b, hb, rfl⟩

/-- `PointedTail A x₀ B` is `T₀` whenever `A` and `B` are `T₀`. -/
theorem t0Space [T0Space A] [T0Space B] : T0Space (PointedTail A x₀ B) := by
  refine ⟨fun z₁ z₂ hin ↦ ?_⟩
  rcases z₁ with a₁ | b₁ <;> rcases z₂ with a₂ | b₂
  · exact congrArg inl ((isOpenEmbedding_inl.isEmbedding.inseparable_iff.1 hin).eq)
  · have h := (inseparable_iff_forall_isOpen.1 hin (inl '' univ)
      (isOpenEmbedding_inl.isOpenMap univ isOpen_univ)).1 ⟨a₁, trivial, rfl⟩
    rcases h with ⟨a, -, ha⟩
    exact (inl_ne_inr a b₂ ha).elim
  · have h := (inseparable_iff_forall_isOpen.1 hin (inl '' univ)
      (isOpenEmbedding_inl.isOpenMap univ isOpen_univ)).2 ⟨a₂, trivial, rfl⟩
    rcases h with ⟨a, -, ha⟩
    exact (inl_ne_inr a b₁ ha).elim
  · exact congrArg inr ((isClosedEmbedding_inr.isEmbedding.inseparable_iff.1 hin).eq)

/-- `PointedTail A x₀ B` is never `T₁` when `B` is nonempty. -/
theorem not_t1Space [Nonempty B] : ¬T1Space (PointedTail A x₀ B) := fun _ ↦ by
  obtain ⟨b⟩ := ‹Nonempty B›
  exact inl_ne_inr x₀ b (specializes_inl_inr (x₀ := x₀) b).eq

/-- `PointedTail A x₀ B` is never `T₂` when `B` is nonempty. -/
theorem not_t2Space [Nonempty B] : ¬T2Space (PointedTail A x₀ B) := fun _ ↦
  not_t1Space (x₀ := x₀) (B := B) inferInstance

/-- `PointedTail A x₀ B` is normal whenever `{x₀}` is closed in normal `A` and `B` is
ultraconnected and nonempty. -/
theorem normalSpace [NormalSpace A] [UltraconnectedSpace B] [Nonempty B]
    (hx₀ : IsClosed ({x₀} : Set A)) : NormalSpace (PointedTail A x₀ B) := by
  refine ⟨fun F G hFc hGc hFG ↦ ?_⟩
  have hBdisj : Disjoint (inr ⁻¹' F) (inr ⁻¹' G) := hFG.preimage inr
  have hempty : inr ⁻¹' F = ∅ ∨ inr ⁻¹' G = ∅ := by
    by_contra h
    push Not at h
    obtain ⟨b₁, hb₁⟩ := h.1
    obtain ⟨b₂, hb₂⟩ := h.2
    obtain ⟨b, hb₁', hb₂'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty b₁ b₂
    have hFcl : IsClosed (inr ⁻¹' F) := hFc.preimage continuous_inr
    have hGcl : IsClosed (inr ⁻¹' G) := hGc.preimage continuous_inr
    exact disjoint_left.1 hBdisj
      (closure_minimal (singleton_subset_iff.2 hb₁) hFcl hb₁')
      (closure_minimal (singleton_subset_iff.2 hb₂) hGcl hb₂')
  have sep_right : ∀ {P Q : Set (PointedTail A x₀ B)}, IsClosed P → IsClosed Q → Disjoint P Q →
      inr ⁻¹' Q = ∅ → ∃ U V, IsOpen U ∧ IsOpen V ∧ P ⊆ U ∧ Q ⊆ V ∧ Disjoint U V := by
    intro P Q hPc hQc hPQ hQempty
    have hx₀_notQ : inl x₀ ∉ Q := fun hxQ ↦ by
      obtain ⟨b⟩ := ‹Nonempty B›
      have hbQ : inr b ∈ Q := hQc.closure_subset_iff.2 (singleton_subset_iff.2 hxQ)
        (specializes_inl_inr b).mem_closure
      have : b ∈ (∅ : Set B) := hQempty ▸ hbQ
      exact this
    have hP1 : IsClosed (inl ⁻¹' P ∪ {x₀}) := (hPc.preimage continuous_inl).union hx₀
    have hQ1 : IsClosed (inl ⁻¹' Q) := hQc.preimage continuous_inl
    have hdisj1 : Disjoint (inl ⁻¹' P ∪ {x₀}) (inl ⁻¹' Q) := by
      rw [disjoint_union_left]
      exact ⟨hPQ.preimage inl, disjoint_singleton_left.2 hx₀_notQ⟩
    obtain ⟨U, V, hUo, hVo, hPU, hQV, hUV⟩ := normal_separation hP1 hQ1 hdisj1
    refine ⟨inl '' U ∪ inr '' univ, inl '' V,
      isOpen_union_image hUo isOpen_univ (hPU (Or.inr rfl)),
      isOpenEmbedding_inl.isOpenMap V hVo, ?_, ?_, ?_⟩
    · rintro (a | b) hz
      · exact Or.inl ⟨a, hPU (Or.inl hz), rfl⟩
      · exact Or.inr ⟨b, trivial, rfl⟩
    · rintro (a | b) hz
      · exact ⟨a, hQV hz, rfl⟩
      · have : b ∈ (∅ : Set B) := hQempty ▸ hz
        exact this.elim
    · rw [disjoint_union_left]
      refine ⟨disjoint_image_of_injective inl_injective hUV, ?_⟩
      rw [disjoint_left]
      rintro _ ⟨b, -, rfl⟩ ⟨a, -, h⟩
      exact inl_ne_inr a b h
  rcases hempty with hFempty | hGempty
  · obtain ⟨U, V, hUo, hVo, hGU, hFV, hUV⟩ := sep_right hGc hFc hFG.symm hFempty
    exact ⟨V, U, hVo, hUo, hFV, hGU, hUV.symm⟩
  · exact sep_right hFc hGc hFG hGempty

/-- `PointedTail A x₀ B` is completely normal whenever `{x₀}` is closed in completely normal `A`
and any two points of `B` are comparable in specialization. -/
theorem completelyNormalSpace [CompletelyNormalSpace A]
    (hx₀ : IsClosed ({x₀} : Set A)) (hBtot : ∀ b₁ b₂ : B, b₁ ⤳ b₂ ∨ b₂ ⤳ b₁) :
    CompletelyNormalSpace (PointedTail A x₀ B) := by
  refine ⟨fun F G hFG hGF ↦ separatedNhds_iff_disjoint.1 ?_⟩
  have hno_both : inr ⁻¹' F = ∅ ∨ inr ⁻¹' G = ∅ := by
    by_contra h
    push Not at h
    obtain ⟨b₁, hb₁⟩ := h.1
    obtain ⟨b₂, hb₂⟩ := h.2
    rcases hBtot b₁ b₂ with h12 | h21
    · have hmem : inr b₂ ∈ closure F :=
        closure_mono (singleton_subset_iff.2 (show inr b₁ ∈ F from hb₁))
          (h12.map continuous_inr).mem_closure
      exact disjoint_left.1 hFG hmem hb₂
    · have hmem : inr b₁ ∈ closure G :=
        closure_mono (singleton_subset_iff.2 (show inr b₂ ∈ G from hb₂))
          (h21.map continuous_inr).mem_closure
      exact disjoint_right.1 hGF hmem hb₁
  have sep_both_empty : inr ⁻¹' F = ∅ → inr ⁻¹' G = ∅ →
      ∃ U V, IsOpen U ∧ IsOpen V ∧ F ⊆ U ∧ G ⊆ V ∧ Disjoint U V := by
    intro hFe hGe
    have h1 : Disjoint (closure (inl ⁻¹' F)) (inl ⁻¹' G) :=
      (hFG.preimage inl).mono_left (continuous_inl.closure_preimage_subset F)
    have h2 : Disjoint (inl ⁻¹' F) (closure (inl ⁻¹' G)) :=
      (hGF.preimage inl).mono_right (continuous_inl.closure_preimage_subset G)
    obtain ⟨U, V, hUo, hVo, hFU, hGV, hUV⟩ := separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
    refine ⟨inl '' U, inl '' V, isOpenEmbedding_inl.isOpenMap U hUo,
      isOpenEmbedding_inl.isOpenMap V hVo, ?_, ?_, disjoint_image_of_injective inl_injective hUV⟩
    · rintro (a | b) hz
      · exact ⟨a, hFU hz, rfl⟩
      · exact (show b ∈ (∅ : Set B) from hFe ▸ hz).elim
    · rintro (a | b) hz
      · exact ⟨a, hGV hz, rfl⟩
      · exact (show b ∈ (∅ : Set B) from hGe ▸ hz).elim
  have sep_one_empty : ∀ {P Q : Set (PointedTail A x₀ B)},
      Disjoint (closure P) Q → Disjoint P (closure Q) →
      (inr ⁻¹' P).Nonempty → inr ⁻¹' Q = ∅ →
      ∃ U V, IsOpen U ∧ IsOpen V ∧ P ⊆ U ∧ Q ⊆ V ∧ Disjoint U V := by
    intro P Q hPQ hQP ⟨b₀, hb₀P⟩ hQe
    have hx₀_notclQ : x₀ ∉ closure (inl ⁻¹' Q) := fun hxcl ↦ by
      have h1 : inl x₀ ∈ closure Q := by
        have hsub : (inl : A → PointedTail A x₀ B) '' closure (inl ⁻¹' Q) ⊆
            closure ((inl : A → PointedTail A x₀ B) '' (inl ⁻¹' Q)) :=
          image_closure_subset_closure_image continuous_inl
        exact closure_mono (image_preimage_subset inl Q) (hsub ⟨x₀, hxcl, rfl⟩)
      have h2 : inr b₀ ∈ closure Q :=
        isClosed_closure.closure_subset_iff.2 (singleton_subset_iff.2 h1)
          (specializes_inl_inr b₀).mem_closure
      exact disjoint_left.1 hQP hb₀P h2
    have h1 : Disjoint (closure (inl ⁻¹' P ∪ {x₀})) (inl ⁻¹' Q) := by
      rw [closure_union, hx₀.closure_eq, disjoint_union_left]
      refine ⟨(hPQ.preimage inl).mono_left (continuous_inl.closure_preimage_subset P), ?_⟩
      rw [disjoint_singleton_left]
      exact fun hxQ ↦ hx₀_notclQ (subset_closure hxQ)
    have h2 : Disjoint (inl ⁻¹' P ∪ {x₀}) (closure (inl ⁻¹' Q)) := by
      rw [disjoint_union_left]
      exact ⟨(hQP.preimage inl).mono_right (continuous_inl.closure_preimage_subset Q),
        disjoint_singleton_left.2 hx₀_notclQ⟩
    obtain ⟨U, V, hUo, hVo, hPU, hQV, hUV⟩ := separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
    refine ⟨inl '' U ∪ inr '' univ, inl '' V,
      isOpen_union_image hUo isOpen_univ (hPU (Or.inr rfl)),
      isOpenEmbedding_inl.isOpenMap V hVo, ?_, ?_, ?_⟩
    · rintro (a | b) hz
      · exact Or.inl ⟨a, hPU (Or.inl hz), rfl⟩
      · exact Or.inr ⟨b, trivial, rfl⟩
    · rintro (a | b) hz
      · exact ⟨a, hQV hz, rfl⟩
      · exact (show b ∈ (∅ : Set B) from hQe ▸ hz).elim
    · rw [disjoint_union_left]
      refine ⟨disjoint_image_of_injective inl_injective hUV, ?_⟩
      rw [disjoint_left]
      rintro _ ⟨b, -, rfl⟩ ⟨a, -, h⟩
      exact inl_ne_inr a b h
  rcases hno_both with hFe | hGe
  · rcases (inr ⁻¹' G).eq_empty_or_nonempty with hGe | hGne
    · exact sep_both_empty hFe hGe
    · obtain ⟨U, V, hUo, hVo, hGU, hFV, hUV⟩ := sep_one_empty hGF.symm hFG.symm hGne hFe
      exact ⟨V, U, hVo, hUo, hFV, hGU, hUV.symm⟩
  · rcases (inr ⁻¹' F).eq_empty_or_nonempty with hFe | hFne
    · exact sep_both_empty hFe hGe
    · exact sep_one_empty hFG hGF hFne hGe

/-- `PointedTail A x₀ B` is connected whenever `A` and `B` are connected (and `B` is nonempty). -/
theorem preconnectedSpace [PreconnectedSpace A] [PreconnectedSpace B] [Nonempty B] :
    PreconnectedSpace (PointedTail A x₀ B) := by
  obtain ⟨b₀⟩ := ‹Nonempty B›
  refine ⟨?_⟩
  have hU : (univ : Set (PointedTail A x₀ B)) =
      (inl '' univ ∪ {inr b₀}) ∪ (inr '' univ) := by
    ext (a | b)
    · exact ⟨fun _ ↦ Or.inl (Or.inl ⟨a, trivial, rfl⟩), fun _ ↦ trivial⟩
    · exact ⟨fun _ ↦ Or.inr ⟨b, trivial, rfl⟩, fun _ ↦ trivial⟩
  rw [hU]
  have h1 : IsPreconnected
      ((inl '' (univ : Set A) ∪ {inr b₀}) : Set (PointedTail A x₀ B)) := by
    refine IsPreconnected.subset_closure (isPreconnected_univ.image inl continuous_inl.continuousOn)
      subset_union_left ?_
    refine union_subset subset_closure (singleton_subset_iff.2 ?_)
    exact closure_mono (singleton_subset_iff.2 (⟨x₀, trivial, rfl⟩ : inl x₀ ∈ inl '' univ))
      (specializes_inl_inr b₀).mem_closure
  have h2 : IsPreconnected ((inr '' (univ : Set B)) : Set (PointedTail A x₀ B)) :=
    isPreconnected_univ.image inr continuous_inr.continuousOn
  exact h1.union (inr b₀) (Or.inr rfl) ⟨b₀, trivial, rfl⟩ h2

/-- `PointedTail A x₀ B` is path connected whenever `A` is path connected. -/
theorem pathPreconnectedSpace [PathPreconnectedSpace A] :
    PathPreconnectedSpace (PointedTail A x₀ B) := by
  refine ⟨fun z₁ z₂ ↦ ?_⟩
  have hto : ∀ z : PointedTail A x₀ B, Joined (inl x₀) z := fun z ↦ by
    rcases z with a | b
    · exact (PathPreconnectedSpace.joined x₀ a).map continuous_inl
    · exact joinedIn_univ.1 ((specializes_inl_inr b).joinedIn (mem_univ _) (mem_univ _))
  exact (hto z₁).symm.trans (hto z₂)

/-- Failure of path connectedness in `A` passes to `PointedTail A x₀ B`. -/
theorem not_pathPreconnectedSpace (h : ¬PathPreconnectedSpace A) :
    ¬PathPreconnectedSpace (PointedTail A x₀ B) := fun _ ↦
  h ⟨fun a₁ a₂ ↦ (PathPreconnectedSpace.joined (inl a₁ : PointedTail A x₀ B) (inl a₂)).map
    continuous_retract⟩

/-- `PointedTail A x₀ B` is locally connected whenever `A` and `B` are locally connected. -/
theorem locallyConnectedSpace [LocallyConnectedSpace A] [LocallyConnectedSpace B] :
    LocallyConnectedSpace (PointedTail A x₀ B) := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro z W hW
  obtain ⟨W', hW'W, hW'o, hzW'⟩ := mem_nhds_iff.1 hW
  rcases z with a | b
  · obtain ⟨U, hUW', hUo, haU, hUc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 ‹_› a (inl ⁻¹' W')
        (hW'o.1.mem_nhds hzW')
    exact ⟨inl '' U, (image_subset_iff.2 hUW').trans hW'W,
      isOpenEmbedding_inl.isOpenMap U hUo, ⟨a, haU, rfl⟩,
      hUc.image inl continuous_inl.continuousOn⟩
  · have hx₀W' : x₀ ∈ inl ⁻¹' W' := hW'o.2.2 ⟨b, hzW'⟩
    obtain ⟨U, hUW', hUo, hx₀U, hUc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 ‹_› x₀ (inl ⁻¹' W')
        (hW'o.1.mem_nhds hx₀W')
    obtain ⟨V, hVW', hVo, hbV, hVc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 ‹_› b (inr ⁻¹' W')
        (hW'o.2.1.mem_nhds hzW')
    refine ⟨inl '' U ∪ inr '' V,
      (union_subset (image_subset_iff.2 hUW') (image_subset_iff.2 hVW')).trans hW'W,
      isOpen_union_image hUo hVo hx₀U, Or.inr ⟨b, hbV, rfl⟩, ?_⟩
    have h1 : IsPreconnected (inl '' U ∪ {inr b} : Set (PointedTail A x₀ B)) := by
      refine IsPreconnected.subset_closure
        (hUc.isPreconnected.image inl continuous_inl.continuousOn)
        subset_union_left (union_subset subset_closure (singleton_subset_iff.2 ?_))
      exact closure_mono (singleton_subset_iff.2 (⟨x₀, hx₀U, rfl⟩ : inl x₀ ∈ inl '' U))
        (specializes_inl_inr b).mem_closure
    have h2 : IsPreconnected (inr '' V : Set (PointedTail A x₀ B)) :=
      hVc.isPreconnected.image inr continuous_inr.continuousOn
    have hEq : (inl '' U ∪ {inr b} : Set (PointedTail A x₀ B)) ∪ inr '' V =
        inl '' U ∪ inr '' V := by
      ext w
      simp only [mem_union, mem_singleton_iff]
      constructor
      · rintro ((h | rfl) | h)
        · exact Or.inl h
        · exact Or.inr ⟨b, hbV, rfl⟩
        · exact Or.inr h
      · rintro (h | h)
        · exact Or.inl (Or.inl h)
        · exact Or.inr h
    refine ⟨⟨inr b, Or.inr ⟨b, hbV, rfl⟩⟩, ?_⟩
    rw [← hEq]
    exact h1.union (inr b) (Or.inr rfl) ⟨b, hbV, rfl⟩ h2

/-- Failure of local connectedness in `A` passes to `PointedTail A x₀ B`. -/
theorem not_locallyConnectedSpace (h : ¬LocallyConnectedSpace A) :
    ¬LocallyConnectedSpace (PointedTail A x₀ B) := fun _ ↦
  h (isOpenEmbedding_inl (x₀ := x₀) (B := B)).locallyConnectedSpace

/-- Failure of local path connectedness in `A` passes to `PointedTail A x₀ B`. -/
theorem not_locallyPathConnectedSpace (h : ¬LocallyPathConnectedSpace A) :
    ¬LocallyPathConnectedSpace (PointedTail A x₀ B) := fun _ ↦
  h (isOpenEmbedding_inl (x₀ := x₀) (B := B)).locallyPathConnectedSpace

/-- `PointedTail A x₀ B` is first countable whenever `A` and `B` are first countable. -/
theorem firstCountableTopology [FirstCountableTopology A] [FirstCountableTopology B] :
    FirstCountableTopology (PointedTail A x₀ B) := by
  refine ⟨fun z ↦ ?_⟩
  rcases z with a | b
  · change (𝓝 (inl a : PointedTail A x₀ B)).IsCountablyGenerated
    rw [← isOpenEmbedding_inl.map_nhds_eq a]
    exact inferInstance
  · obtain ⟨U, hUanti, hUbas⟩ := (nhds_basis_opens x₀).exists_antitone_subbasis
    obtain ⟨V, hVanti, hVbas⟩ := (nhds_basis_opens b).exists_antitone_subbasis
    have hbasis : (𝓝 (inr b : PointedTail A x₀ B)).HasBasis (fun _ : ℕ ↦ True)
        (fun n ↦ inl '' U n ∪ inr '' V n) := by
      refine ⟨fun S ↦ ?_⟩
      constructor
      · intro hS
        obtain ⟨W, hWS, hWo, hbW⟩ := mem_nhds_iff.1 hS
        obtain ⟨n₁, hn₁⟩ := hUbas.mem_iff.1 (hWo.1.mem_nhds (hWo.2.2 ⟨b, hbW⟩))
        obtain ⟨n₂, hn₂⟩ := hVbas.mem_iff.1 (hWo.2.1.mem_nhds hbW)
        refine ⟨max n₁ n₂, trivial, Subset.trans (union_subset ?_ ?_) hWS⟩
        · exact image_subset_iff.2 ((hUbas.antitone (le_max_left n₁ n₂)).trans hn₁)
        · exact image_subset_iff.2 ((hVbas.antitone (le_max_right n₁ n₂)).trans hn₂)
      · rintro ⟨n, -, hn⟩
        exact mem_of_superset
          ((isOpen_union_image (hUanti n).2 (hVanti n).2 (hUanti n).1).mem_nhds
            (Or.inr ⟨b, (hVanti n).1, rfl⟩)) hn
    change (𝓝 (inr b : PointedTail A x₀ B)).IsCountablyGenerated
    exact hbasis.isCountablyGenerated

/-- `PointedTail A x₀ B` is separable whenever `A` is separable. -/
theorem separableSpace [SeparableSpace A] : SeparableSpace (PointedTail A x₀ B) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense A
  refine ⟨⟨inl '' D, hDc.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨z, hzU⟩
  have hne : (inl ⁻¹' U).Nonempty := by
    rcases z with a | b
    · exact ⟨a, hzU⟩
    · exact ⟨x₀, hUo.2.2 ⟨b, hzU⟩⟩
  obtain ⟨d, hdU, hdD⟩ := hDd.inter_open_nonempty (inl ⁻¹' U) hUo.1 hne
  exact ⟨inl d, hdU, mem_image_of_mem _ hdD⟩

/-- `PointedTail A x₀ B` is countably compact whenever `A` and `B` are countably compact. -/
theorem countablyCompactSpace [CountablyCompactSpace A] [CountablyCompactSpace B] :
    CountablyCompactSpace (PointedTail A x₀ B) := by
  refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUo hUcov ↦ ?_⟩
  have hAcov : (univ : Set A) ⊆ ⋃ n, inl ⁻¹' U n := fun a _ ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hUcov (mem_univ (inl a)))
    exact mem_iUnion.2 ⟨n, hn⟩
  have hBcov : (univ : Set B) ⊆ ⋃ n, inr ⁻¹' U n := fun b _ ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hUcov (mem_univ (inr b)))
    exact mem_iUnion.2 ⟨n, hn⟩
  obtain ⟨tA, htAf, htA⟩ :=
    isCountablyCompact_iff_countable_open_cover'.1
      (CountablyCompactSpace.isCountablyCompact_univ (E := A))
      (fun n ↦ inl ⁻¹' U n) (fun n ↦ (hUo n).1) hAcov
  obtain ⟨tB, htBf, htB⟩ :=
    isCountablyCompact_iff_countable_open_cover'.1
      (CountablyCompactSpace.isCountablyCompact_univ (E := B))
      (fun n ↦ inr ⁻¹' U n) (fun n ↦ (hUo n).2.1) hBcov
  refine ⟨tA ∪ tB, htAf.union htBf, fun z _ ↦ ?_⟩
  rcases z with a | b
  · obtain ⟨n, hn, ha⟩ := mem_iUnion₂.1 (htA (mem_univ a))
    exact mem_iUnion₂.2 ⟨n, Or.inl hn, ha⟩
  · obtain ⟨n, hn, hb⟩ := mem_iUnion₂.1 (htB (mem_univ b))
    exact mem_iUnion₂.2 ⟨n, Or.inr hn, hb⟩

/-- Failure of countable compactness in `A` passes to `PointedTail A x₀ B`. -/
theorem not_countablyCompactSpace (h : ¬CountablyCompactSpace A) :
    ¬CountablyCompactSpace (PointedTail A x₀ B) := fun hcc ↦ by
  apply h
  rw [← isCountablyCompact_univ_iff, ← retract_surjective (x₀ := x₀) (B := B) |>.range_eq,
    ← image_univ]
  exact hcc.isCountablyCompact_univ.image continuous_retract

/-- `PointedTail A x₀ B` is sequentially compact whenever `A` and `B` are sequentially compact. -/
theorem seqCompactSpace [SeqCompactSpace A] [SeqCompactSpace B] :
    SeqCompactSpace (PointedTail A x₀ B) := by
  classical
  refine ⟨fun f _ ↦ ?_⟩
  by_cases hA : {n : ℕ | ∃ a : A, f n = inl a}.Infinite
  · let φ : ℕ → ℕ := Nat.nth (fun n ↦ ∃ a : A, f n = inl a)
    have hφ : StrictMono φ := Nat.nth_strictMono hA
    have hφmem : ∀ k, ∃ a : A, f (φ k) = inl a := fun k ↦ Nat.nth_mem_of_infinite hA k
    choose g hg using hφmem
    obtain ⟨a, -, ψ, hψ, ha⟩ := SeqCompactSpace.isSeqCompact_univ (x := g) (fun _ ↦ mem_univ _)
    refine ⟨inl a, mem_univ _, φ ∘ ψ, hφ.comp hψ, ?_⟩
    have hcomp : f ∘ (φ ∘ ψ) = inl ∘ (g ∘ ψ) := funext fun k ↦ hg (ψ k)
    rw [hcomp]
    exact (continuous_inl.tendsto a).comp ha
  · have hB : {n : ℕ | ∃ b : B, f n = inr b}.Infinite := by
      have hfin : {n : ℕ | ∃ a : A, f n = inl a}.Finite := Set.not_infinite.1 hA
      have hcompl : ({n : ℕ | ∃ a : A, f n = inl a})ᶜ.Infinite := hfin.infinite_compl
      exact hcompl.mono fun n hn ↦ by
        rcases hf : f n with a | b
        · exact (hn ⟨a, hf⟩).elim
        · exact ⟨b, hf⟩
    let φ : ℕ → ℕ := Nat.nth (fun n ↦ ∃ b : B, f n = inr b)
    have hφ : StrictMono φ := Nat.nth_strictMono hB
    have hφmem : ∀ k, ∃ b : B, f (φ k) = inr b := fun k ↦ Nat.nth_mem_of_infinite hB k
    choose g hg using hφmem
    obtain ⟨b, -, ψ, hψ, hb⟩ := SeqCompactSpace.isSeqCompact_univ (x := g) (fun _ ↦ mem_univ _)
    refine ⟨inr b, mem_univ _, φ ∘ ψ, hφ.comp hψ, ?_⟩
    have hcomp : f ∘ (φ ∘ ψ) = inr ∘ (g ∘ ψ) := funext fun k ↦ hg (ψ k)
    rw [hcomp]
    exact (continuous_inr.tendsto b).comp hb

/-- Failure of sequential compactness in `A` passes to `PointedTail A x₀ B`. -/
theorem not_seqCompactSpace (h : ¬SeqCompactSpace A) :
    ¬SeqCompactSpace (PointedTail A x₀ B) := fun hsc ↦ by
  apply h
  refine ⟨fun g _ ↦ ?_⟩
  obtain ⟨z, -, φ, hφ, hz⟩ := hsc.isSeqCompact_univ (x := inl ∘ g) (fun _ ↦ mem_univ _)
  exact ⟨retract z, mem_univ _, φ, hφ, by
    simpa only [Function.comp_def, retract_inl] using (continuous_retract.tendsto z).comp hz⟩

/-- `PointedTail A x₀ B` is weakly locally compact whenever `A` and `B` are. -/
theorem weaklyLocallyCompactSpace [WeaklyLocallyCompactSpace A] [WeaklyLocallyCompactSpace B] :
    WeaklyLocallyCompactSpace (PointedTail A x₀ B) := by
  refine ⟨fun z ↦ ?_⟩
  rcases z with a | b
  · obtain ⟨K, hKc, hKnhd⟩ := exists_compact_mem_nhds a
    refine ⟨inl '' K, hKc.image continuous_inl, ?_⟩
    change inl '' K ∈ 𝓝 (inl a)
    rw [← isOpenEmbedding_inl.map_nhds_eq a]
    exact Filter.image_mem_map hKnhd
  · obtain ⟨KA, hKAc, hKAnhd⟩ := exists_compact_mem_nhds x₀
    obtain ⟨KB, hKBc, hKBnhd⟩ := exists_compact_mem_nhds b
    obtain ⟨U, hUKA, hUo, hx₀U⟩ := mem_nhds_iff.1 hKAnhd
    obtain ⟨V, hVKB, hVo, hbV⟩ := mem_nhds_iff.1 hKBnhd
    refine ⟨inl '' KA ∪ inr '' KB,
      (hKAc.image continuous_inl).union (hKBc.image continuous_inr),
      mem_of_superset ((isOpen_union_image hUo hVo hx₀U).mem_nhds (Or.inr ⟨b, hbV, rfl⟩))
        (union_subset_union (image_mono hUKA) (image_mono hVKB))⟩

/-- Failure of weak local compactness in `B` passes to `PointedTail A x₀ B`. -/
theorem not_weaklyLocallyCompactSpace_right (h : ¬WeaklyLocallyCompactSpace B) :
    ¬WeaklyLocallyCompactSpace (PointedTail A x₀ B) := fun _ ↦
  h (isClosedEmbedding_inr (x₀ := x₀) (B := B)).weaklyLocallyCompactSpace

/-- Failure of Lindelöfness in `B` passes to `PointedTail A x₀ B`. -/
theorem not_lindelofSpace_right (h : ¬LindelofSpace B) :
    ¬LindelofSpace (PointedTail A x₀ B) := fun _ ↦ by
  apply h
  rw [← isLindelof_univ_iff,
    (isClosedEmbedding_inr (x₀ := x₀) (B := B)).isInducing.isLindelof_iff, image_univ]
  exact (isClosedEmbedding_inr (x₀ := x₀) (B := B)).isClosed_range.isLindelof

/-- Failure of compactness in `B` passes to `PointedTail A x₀ B`. -/
theorem not_compactSpace_right (h : ¬CompactSpace B) :
    ¬CompactSpace (PointedTail A x₀ B) := fun _ ↦
  h (isClosedEmbedding_inr (x₀ := x₀) (B := B)).compactSpace

/-- Failure of σ-compactness in `B` passes to `PointedTail A x₀ B`. -/
theorem not_sigmaCompactSpace_right (h : ¬SigmaCompactSpace B) :
    ¬SigmaCompactSpace (PointedTail A x₀ B) := fun _ ↦
  h (isClosedEmbedding_inr (x₀ := x₀) (B := B)).sigmaCompactSpace

end PointedTail

/-! ### 2. Countable power `ℕ → LeftRay` -/

/-- Any two points in `LeftRay` are comparable in specialization. -/
theorem leftRay_specializes_total (a b : LeftRay) : a ⤳ b ∨ b ⤳ a := by
  rcases le_total a b with hab | hba
  · exact Or.inl (LeftRay.specializes_iff.2 hab)
  · exact Or.inr (LeftRay.specializes_iff.2 hba)

/-- `LeftRay` is ultraconnected. -/
theorem leftRay_ultraconnectedSpace : UltraconnectedSpace LeftRay := by
  rw [ultraconnectedSpace_iff_exists_specializes]
  intro a b
  exact ⟨max a b, LeftRay.specializes_iff.2 (le_max_left a b),
    LeftRay.specializes_iff.2 (le_max_right a b)⟩

/-- `ℕ → LeftRay` is ultraconnected (hence normal, connected, and path connected). -/
theorem piNat_leftRay_ultraconnectedSpace : UltraconnectedSpace (ℕ → LeftRay) := by
  rw [ultraconnectedSpace_iff_exists_specializes]
  intro f g
  refine ⟨fun k ↦ max (f k) (g k), ?_, ?_⟩
  · rw [specializes_pi]
    intro k
    exact LeftRay.specializes_iff.2 (le_max_left _ _)
  · rw [specializes_pi]
    intro k
    exact LeftRay.specializes_iff.2 (le_max_right _ _)

/-- `ℕ → LeftRay` is sequentially compact (every sequence converges to its coordinatewise upper
bound). -/
theorem piNat_leftRay_seqCompactSpace : SeqCompactSpace (ℕ → LeftRay) := by
  refine ⟨fun f _ ↦ ?_⟩
  have hbdd : ∀ k : ℕ, ∃ β : LeftRay, ∀ n : ℕ, f n k ≤ β := fun k ↦
    let ⟨β, hβ⟩ := LeftRay.bddAbove_of_countable (countable_range fun n ↦ f n k)
    ⟨β, fun n ↦ hβ ⟨n, rfl⟩⟩
  choose g hg using hbdd
  refine ⟨g, mem_univ _, id, strictMono_id, ?_⟩
  rw [tendsto_pi_nhds]
  intro k
  rw [tendsto_nhds]
  intro U hUo hgkU
  refine Filter.Eventually.of_forall fun n ↦ ?_
  exact (LeftRay.specializes_iff.2 (hg k n)).mem_open hUo hgkU

/-- `ℕ → LeftRay` is not weakly locally compact (every compact neighbourhood projects surjectively
onto almost all coordinates, which would make `LeftRay` compact). -/
theorem piNat_leftRay_not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace (ℕ → LeftRay) := by
  intro h
  obtain ⟨K, hKc, hKnhd⟩ := h.exists_compact_mem_nhds (fun _ ↦ (⊥ : LeftRay))
  rw [nhds_pi, Filter.mem_pi'] at hKnhd
  obtain ⟨J, t, ht, hsub⟩ := hKnhd
  obtain ⟨j, hj⟩ : ∃ j : ℕ, j ∉ J := Infinite.exists_notMem_finset J
  have hsurj : (fun f : ℕ → LeftRay ↦ f j) '' K = univ := by
    refine eq_univ_of_forall fun α ↦ ?_
    refine ⟨Function.update (fun _ ↦ (⊥ : LeftRay)) j α, hsub ?_, by simp⟩
    intro i hi
    have hij : i ≠ j := fun hEq ↦ hj (hEq ▸ hi)
    simp only [Function.update_of_ne hij]
    exact mem_of_mem_nhds (ht i)
  have hcomp : CompactSpace LeftRay := by
    rw [← isCompact_univ_iff, ← hsurj]
    exact hKc.image (continuous_apply j)
  exact LeftRay.not_compactSpace hcomp

/-- `ℕ → LeftRay` is locally path connected: every basic open box is closed downward under
specialization, so any two points in it join via their coordinatewise minimum. -/
theorem piNat_leftRay_locallyPathConnectedSpace : LocallyPathConnectedSpace (ℕ → LeftRay) := by
  refine ⟨fun f ↦ ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨U, ⟨hUnhd, _⟩, hUW⟩ ↦ mem_of_superset hUnhd hUW⟩⟩⟩
  rw [nhds_pi, Filter.mem_pi'] at hW
  obtain ⟨J, t, ht, hJt⟩ := hW
  have hopen : ∀ k : ℕ, ∃ u : Set LeftRay, u ⊆ t k ∧ IsOpen u ∧ f k ∈ u := fun k ↦
    mem_nhds_iff.1 (ht k)
  choose u huSub huOpen hfu using hopen
  let U : Set (ℕ → LeftRay) := (J : Set ℕ).pi u
  have hUo : IsOpen U := isOpen_set_pi J.finite_toSet fun k _ ↦ huOpen k
  have hfU : f ∈ U := fun k _ ↦ hfu k
  have hUW : U ⊆ W := fun g hg ↦ hJt fun k hk ↦ huSub k (hg k hk)
  refine ⟨U, ⟨hUo.mem_nhds hfU, ⟨f, hfU, fun g hg ↦ ?_⟩⟩, hUW⟩
  let h : ℕ → LeftRay := fun k ↦ min (f k) (g k)
  have hhU : h ∈ U := fun k hk ↦
    (LeftRay.specializes_iff.2 (min_le_left (f k) (g k))).mem_open (huOpen k) (hfu k)
  have hhf : h ⤳ f := specializes_pi.2 fun k ↦ LeftRay.specializes_iff.2 (min_le_left (f k) (g k))
  have hhg : h ⤳ g := specializes_pi.2 fun k ↦ LeftRay.specializes_iff.2 (min_le_right (f k) (g k))
  exact (hhf.joinedIn hhU hfU).symm.trans (hhg.joinedIn hhU hg)

/-- `ℕ → LeftRay` is separable: the constant-`⊥` function specializes to every point, so its
singleton is dense. -/
theorem piNat_leftRay_separableSpace : SeparableSpace (ℕ → LeftRay) := by
  refine ⟨⟨{fun _ : ℕ ↦ (⊥ : LeftRay)}, countable_singleton _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨g, hgU⟩
  have hspec : (fun _ : ℕ ↦ (⊥ : LeftRay)) ⤳ g :=
    specializes_pi.2 fun k ↦ LeftRay.specializes_iff.2 bot_le
  exact ⟨fun _ ↦ (⊥ : LeftRay), hspec.mem_open hUo hgU, rfl⟩

/-- `CofiniteTopology ℕ` is sequentially compact. -/
theorem cofiniteNat_seqCompactSpace : SeqCompactSpace (CofiniteTopology ℕ) := by
  classical
  refine ⟨fun f _ ↦ ?_⟩
  by_cases h : ∃ a : CofiniteTopology ℕ, {n : ℕ | f n = a}.Infinite
  · obtain ⟨a, hinf⟩ := h
    let φ : ℕ → ℕ := Nat.nth (fun n ↦ f n = a)
    refine ⟨a, mem_univ _, φ, Nat.nth_strictMono hinf, ?_⟩
    have hconst : f ∘ φ = fun _ ↦ a := funext fun k ↦ Nat.nth_mem_of_infinite hinf k
    rw [hconst]
    exact tendsto_const_nhds
  · push Not at h
    refine ⟨CofiniteTopology.of 0, mem_univ _, id, strictMono_id, ?_⟩
    rw [tendsto_nhds]
    intro U hUo h0U
    have hcomplFin : Uᶜ.Finite :=
      CofiniteTopology.isOpen_iff.1 hUo ⟨_, h0U⟩
    have hbadFin : (f ⁻¹' Uᶜ).Finite := by
      have hEq : f ⁻¹' Uᶜ = ⋃ a ∈ Uᶜ, {n : ℕ | f n = a} := by
        ext n
        simp
      rw [hEq]
      exact hcomplFin.biUnion fun a _ ↦ h a
    change ∀ᶠ n in atTop, f n ∈ U
    rw [Filter.eventually_atTop]
    obtain ⟨N, hN⟩ := hbadFin.bddAbove
    refine ⟨N + 1, fun n hn ↦ ?_⟩
    by_contra hnot
    exact (Nat.lt_succ_of_le (hN hnot)).not_ge hn

/-- `CofiniteTopology ℕ` is not locally path connected, since every nonempty open set is infinite
while every path component is a singleton. -/
theorem cofiniteNat_not_locallyPathConnectedSpace :
    ¬LocallyPathConnectedSpace (CofiniteTopology ℕ) := by
  intro h
  have hmem : (univ : Set (CofiniteTopology ℕ)) ∈ 𝓝 (CofiniteTopology.of 0) := univ_mem
  obtain ⟨U, ⟨hUnhd, hUpc⟩, -⟩ :=
    (h.path_connected_basis (CofiniteTopology.of 0)).mem_iff.1 hmem
  obtain ⟨V, hVU, hVo, h0V⟩ := mem_nhds_iff.1 hUnhd
  have hVinf : V.Infinite := by
    simpa only [compl_compl] using (CofiniteTopology.isOpen_iff.1 hVo ⟨_, h0V⟩).infinite_compl
  obtain ⟨x, hxV, hxne⟩ := (hVinf.sdiff (finite_singleton (CofiniteTopology.of 0))).nonempty
  have hjoin : Joined (CofiniteTopology.of 0) x :=
    (hUpc.joinedIn _ (hVU h0V) _ (hVU hxV)).joined
  have hxmem : x ∈ pathComponent (CofiniteTopology.of 0) := hjoin
  rw [CofiniteNat.pathComponent_eq_singleton] at hxmem
  exact hxne hxmem

/-! ### 3. Local path connectedness of `ConnectedEberleinComb.Space` -/

/-- Moving along a single hair `{t} × [0, 1]` in `ConnectedEberleinComb.Space` is continuous. -/
private theorem connectedEberleinComb_continuous_hair (t : I) :
    Continuous (fun s : I ↦ (⟨t, s⟩ : ConnectedEberleinComb.Space)) := by
  rw [ConnectedEberleinComb.isEmbedding_emb.continuous_iff]
  refine continuous_pi fun γ ↦ ?_
  cases γ with
  | none => exact (continuous_const : Continuous fun _ : I ↦ (t : ℝ))
  | some u =>
    by_cases hu : u = t
    · simpa [ConnectedEberleinComb.emb, hu] using
        (continuous_subtypeVal : Continuous (Subtype.val : I → ℝ))
    · simpa [ConnectedEberleinComb.emb, hu] using continuous_const

/-- Moving along the base line `[0, 1] × {0}` in `ConnectedEberleinComb.Space` is continuous. -/
private theorem connectedEberleinComb_continuous_baseLine :
    Continuous (fun t : I ↦ (⟨t, 0⟩ : ConnectedEberleinComb.Space)) := by
  rw [ConnectedEberleinComb.isEmbedding_emb.continuous_iff]
  refine continuous_pi fun γ ↦ ?_
  cases γ with
  | none => exact continuous_subtypeVal
  | some u =>
    have hEq : (fun t : I ↦ ConnectedEberleinComb.emb ⟨t, 0⟩ (some u)) = fun _ ↦ (0 : ℝ) := by
      ext t
      simp [ConnectedEberleinComb.emb]
    change Continuous (fun t : I ↦ ConnectedEberleinComb.emb ⟨t, 0⟩ (some u))
    rw [hEq]
    exact continuous_const

/-- `ConnectedEberleinComb.Space` is locally path connected: above the base line each hair
`{t} × (0, 1]` is open and locally Euclidean, while every basic open box around `(t₀, 0)` is
star-shaped along hairs down to the base and horizontally along the base to `(t₀, 0)`. -/
theorem connectedEberleinComb_locallyPathConnectedSpace :
    LocallyPathConnectedSpace ConnectedEberleinComb.Space := by
  classical
  refine ⟨fun x ↦ ⟨fun W ↦ ⟨fun hW' ↦ ?_, fun ⟨U, ⟨hUnhd, _⟩, hUW⟩ ↦ mem_of_superset hUnhd hUW⟩⟩⟩
  rw [ConnectedEberleinComb.isEmbedding_emb.nhds_eq_comap, nhds_pi, Filter.mem_comap] at hW'
  obtain ⟨S, hS, hSW⟩ := hW'
  rw [Filter.mem_pi'] at hS
  obtain ⟨F, t, ht, hFt⟩ := hS
  let F' : Finset (Option I) := insert none (insert (some x.base) F)
  have hFball : ∀ γ : Option I, ∃ δ : ℝ, 0 < δ ∧
      Metric.ball (ConnectedEberleinComb.emb x γ) δ ⊆ t γ := fun γ ↦
    Metric.mem_nhds_iff.1 (ht γ)
  choose δ hδpos hδsub using hFball
  let ε₀ : ℝ := F'.inf' (Finset.insert_nonempty _ _) δ
  have hε₀pos : 0 < ε₀ := (Finset.lt_inf'_iff _).2 fun γ _ ↦ hδpos γ
  have hε₀le : ∀ γ ∈ F', ε₀ ≤ δ γ := fun γ hγ ↦ Finset.inf'_le δ hγ
  by_cases hh : (x.height : ℝ) = 0
  · let U : Set ConnectedEberleinComb.Space :=
      ConnectedEberleinComb.emb ⁻¹'
        Set.pi (F' : Set (Option I)) (fun γ ↦ Metric.ball (ConnectedEberleinComb.emb x γ) ε₀)
    have hUo : IsOpen U :=
      (isOpen_set_pi F'.finite_toSet fun _ _ ↦ Metric.isOpen_ball).preimage
        ConnectedEberleinComb.continuous_emb
    have hxU : x ∈ U := fun _ _ ↦ Metric.mem_ball_self hε₀pos
    have hUW : U ⊆ W := fun y hy ↦ hSW (hFt fun γ hγ ↦
      hδsub γ (Metric.ball_subset_ball (hε₀le γ (Finset.mem_insert_of_mem
        (Finset.mem_insert_of_mem hγ))) (hy γ (Finset.mem_insert_of_mem
        (Finset.mem_insert_of_mem hγ)))))
    refine ⟨U, ⟨hUo.mem_nhds hxU, ⟨x, hxU, fun y hy ↦ ?_⟩⟩, hUW⟩
    have hx0 : x = ⟨x.base, 0⟩ := by
      cases x with | mk b h =>
        simp only [ConnectedEberleinComb.Space.mk.injEq, true_and]
        exact Subtype.ext hh
    have h1 : JoinedIn U y ⟨y.base, 0⟩ := by
      let f : I → ConnectedEberleinComb.Space := fun u ↦
        ⟨y.base, ⟨(1 - (u : ℝ)) * (y.height : ℝ),
          mul_nonneg (sub_nonneg.2 u.property.2) y.height.property.1,
          by nlinarith [u.property.1, u.property.2, y.height.property.1, y.height.property.2]⟩⟩
      have hfcont : Continuous f :=
        (connectedEberleinComb_continuous_hair y.base).comp
          (Continuous.subtype_mk
            ((continuous_const.sub continuous_subtypeVal).mul continuous_const) _)
      refine ⟨⟨⟨f, hfcont⟩, ?_, ?_⟩, fun u ↦ ?_⟩
      · cases y; simp [f]
      · simp [f]
      · intro γ hγ
        have hyγ : dist (ConnectedEberleinComb.emb y γ) (ConnectedEberleinComb.emb x γ) < ε₀ :=
          hy γ hγ
        cases γ with
        | none => simpa [f, ConnectedEberleinComb.emb] using hyγ
        | some v =>
          rw [Metric.mem_ball, Real.dist_eq]
          rw [Real.dist_eq] at hyγ
          have hxγ : ConnectedEberleinComb.emb x (some v) = 0 := by
            simp [ConnectedEberleinComb.emb, hh]
          rw [hxγ, sub_zero] at hyγ ⊢
          by_cases hv : v = y.base
          · simp only [Path.coe_mk_mk, f, ConnectedEberleinComb.emb, hv, ↓reduceIte] at hyγ ⊢
            have hnn : 0 ≤ (1 - (u : ℝ)) * (y.height : ℝ) :=
              mul_nonneg (sub_nonneg.2 u.property.2) y.height.property.1
            rw [abs_of_nonneg hnn]
            rw [abs_of_nonneg y.height.property.1] at hyγ
            calc (1 - (u : ℝ)) * (y.height : ℝ) ≤ 1 * (y.height : ℝ) :=
                  mul_le_mul_of_nonneg_right (by linarith [u.property.1]) y.height.property.1
              _ = (y.height : ℝ) := one_mul _
              _ < ε₀ := hyγ
          · simpa [Path.coe_mk_mk, f, ConnectedEberleinComb.emb, hv] using hε₀pos
    have h2 : JoinedIn U ⟨y.base, 0⟩ x := by
      let g : I → ConnectedEberleinComb.Space := fun u ↦
        ⟨⟨(1 - (u : ℝ)) * (y.base : ℝ) + (u : ℝ) * (x.base : ℝ),
          add_nonneg (mul_nonneg (sub_nonneg.2 u.property.2) y.base.property.1)
            (mul_nonneg u.property.1 x.base.property.1),
          by nlinarith [u.property.1, u.property.2, y.base.property.2, x.base.property.2]⟩, 0⟩
      have hgcont : Continuous g :=
        connectedEberleinComb_continuous_baseLine.comp
          (Continuous.subtype_mk
            (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
              (continuous_subtypeVal.mul continuous_const)) _)
      refine ⟨⟨⟨g, hgcont⟩, ?_, ?_⟩, fun u ↦ ?_⟩
      · simp [g]
      · simpa [g] using hx0.symm
      · intro γ hγ
        cases γ with
        | none =>
          have hynone : |(y.base : ℝ) - (x.base : ℝ)| < ε₀ := by
            simpa [ConnectedEberleinComb.emb, Real.dist_eq] using
              hy none (Finset.mem_insert_self _ _)
          rw [Metric.mem_ball, Real.dist_eq]
          simp only [Path.coe_mk_mk, g, ConnectedEberleinComb.emb]
          have hEq : (1 - (u : ℝ)) * (y.base : ℝ) + (u : ℝ) * (x.base : ℝ) - (x.base : ℝ) =
              (1 - (u : ℝ)) * ((y.base : ℝ) - (x.base : ℝ)) := by ring
          rw [hEq, abs_mul, abs_of_nonneg (sub_nonneg.2 u.property.2)]
          calc (1 - (u : ℝ)) * |(y.base : ℝ) - (x.base : ℝ)|
              ≤ 1 * |(y.base : ℝ) - (x.base : ℝ)| :=
                mul_le_mul_of_nonneg_right (by linarith [u.property.1]) (abs_nonneg _)
            _ = |(y.base : ℝ) - (x.base : ℝ)| := one_mul _
            _ < ε₀ := hynone
        | some v =>
          rw [Metric.mem_ball, Real.dist_eq]
          simp [g, ConnectedEberleinComb.emb, hh, hε₀pos]
    exact (h1.trans h2).symm
  · have hhpos : 0 < (x.height : ℝ) := lt_of_le_of_ne x.height.property.1 (Ne.symm hh)
    let ε : ℝ := min ε₀ (x.height : ℝ)
    have hεpos : 0 < ε := lt_min hε₀pos hhpos
    let U : Set ConnectedEberleinComb.Space :=
      ConnectedEberleinComb.emb ⁻¹'
        Set.pi (F' : Set (Option I)) (fun γ ↦ Metric.ball (ConnectedEberleinComb.emb x γ) ε)
    have hUo : IsOpen U :=
      (isOpen_set_pi F'.finite_toSet fun _ _ ↦ Metric.isOpen_ball).preimage
        ConnectedEberleinComb.continuous_emb
    have hxU : x ∈ U := fun _ _ ↦ Metric.mem_ball_self hεpos
    have hUW : U ⊆ W := fun y hy ↦ hSW (hFt fun γ hγ ↦
      hδsub γ (Metric.ball_subset_ball ((min_le_left _ _).trans
        (hε₀le γ (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hγ))))
        (hy γ (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hγ)))))
    refine ⟨U, ⟨hUo.mem_nhds hxU, ⟨x, hxU, fun y hy ↦ ?_⟩⟩, hUW⟩
    have hbase : y.base = x.base := by
      have hmem := hy (some x.base) (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))
      rw [Metric.mem_ball, Real.dist_eq] at hmem
      by_contra hne
      have hy0 : ConnectedEberleinComb.emb y (some x.base) = 0 := by
        simp [ConnectedEberleinComb.emb, Ne.symm hne]
      have hx1 : ConnectedEberleinComb.emb x (some x.base) = (x.height : ℝ) := by
        simp [ConnectedEberleinComb.emb]
      rw [hy0, hx1, zero_sub, abs_neg, abs_of_pos hhpos] at hmem
      exact (min_le_right ε₀ (x.height : ℝ)).not_gt hmem
    let f : I → ConnectedEberleinComb.Space := fun u ↦
      ⟨x.base, ⟨(1 - (u : ℝ)) * (x.height : ℝ) + (u : ℝ) * (y.height : ℝ),
        add_nonneg (mul_nonneg (sub_nonneg.2 u.property.2) x.height.property.1)
          (mul_nonneg u.property.1 y.height.property.1),
        by nlinarith [u.property.1, u.property.2, x.height.property.2, y.height.property.2]⟩⟩
    have hfcont : Continuous f :=
      (connectedEberleinComb_continuous_hair x.base).comp
        (Continuous.subtype_mk
          (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            (continuous_subtypeVal.mul continuous_const)) _)
    refine ⟨⟨⟨f, hfcont⟩, ?_, ?_⟩, fun u ↦ ?_⟩
    · cases x; simp [f]
    · cases y with | mk yb yh =>
        have hbase' : x.base = yb := hbase.symm
        simp [f, hbase']
    · intro γ hγ
      cases γ with
      | none =>
        rw [Metric.mem_ball, Real.dist_eq]
        simp [f, ConnectedEberleinComb.emb, hεpos]
      | some v =>
        by_cases hv : v = x.base
        · have hyh : |(y.height : ℝ) - (x.height : ℝ)| < ε := by
            have hmem := hy (some x.base) (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))
            simpa [ConnectedEberleinComb.emb, hbase, Real.dist_eq] using hmem
          rw [Metric.mem_ball, Real.dist_eq]
          simp only [Path.coe_mk_mk, f, ConnectedEberleinComb.emb, hv, ↓reduceIte]
          have hEq : (1 - (u : ℝ)) * (x.height : ℝ) + (u : ℝ) * (y.height : ℝ) - (x.height : ℝ) =
              (u : ℝ) * ((y.height : ℝ) - (x.height : ℝ)) := by ring
          rw [hEq, abs_mul, abs_of_nonneg u.property.1]
          calc (u : ℝ) * |(y.height : ℝ) - (x.height : ℝ)|
              ≤ 1 * |(y.height : ℝ) - (x.height : ℝ)| :=
                mul_le_mul_of_nonneg_right u.property.2 (abs_nonneg _)
            _ = |(y.height : ℝ) - (x.height : ℝ)| := one_mul _
            _ < ε := hyh
        · rw [Metric.mem_ball, Real.dist_eq]
          simpa [f, ConnectedEberleinComb.emb, hv] using hεpos

/-! ### 4. Local connectedness of `ClosedQuotient` and `HellyModDoubleArrow` -/

/-- Collapsing a nonempty closed subset `F` of a locally connected space `X` to a point yields a
locally connected space. -/
theorem closedQuotient_locallyConnectedSpace {X : Type*} [TopologicalSpace X]
    [LocallyConnectedSpace X] {F : Set X} (hFc : IsClosed F) (hFne : F.Nonempty) :
    LocallyConnectedSpace (CompactHausdorff.ClosedQuotient X F) := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro z W' hW'
  obtain ⟨W, hWW', hWo, hzW⟩ := mem_nhds_iff.1 hW'
  have hUo : IsOpen (CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W) :=
    (CompactHausdorff.ClosedQuotient.isOpen_iff W).1 hWo
  cases z with
  | none =>
    have hFU : F ⊆ CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W := fun x hx ↦ by
      change CompactHausdorff.ClosedQuotient.quot (F := F) x ∈ W
      rw [(CompactHausdorff.ClosedQuotient.quot_eq_pt_iff x).2 hx]
      exact hzW
    let V : Set X := ⋃ x ∈ F, connectedComponentIn
      (CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W) x
    have hVo : IsOpen V := isOpen_biUnion fun x _ ↦ hUo.connectedComponentIn
    have hFV : F ⊆ V := fun x hx ↦
      mem_biUnion hx (mem_connectedComponentIn (hFU hx))
    have hVU : V ⊆ CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W :=
      iUnion₂_subset fun _ _ ↦ connectedComponentIn_subset _ _
    have hpre : CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹'
        (CompactHausdorff.ClosedQuotient.quot (F := F) '' V) = V := by
      ext y
      constructor
      · rintro ⟨x, hxV, hxy⟩
        by_cases hyF : y ∈ F
        · exact hFV hyF
        · have hxF : x ∉ F := fun hxF ↦
            hyF ((CompactHausdorff.ClosedQuotient.quot_eq_pt_iff y).1
              (hxy.symm.trans ((CompactHausdorff.ClosedQuotient.quot_eq_pt_iff x).2 hxF)))
          have hEq : x = y := by
            rw [CompactHausdorff.ClosedQuotient.quot_of_notMem hxF,
              CompactHausdorff.ClosedQuotient.quot_of_notMem hyF] at hxy
            exact congrArg Subtype.val (CompactHausdorff.ClosedQuotient.of_injective hxy)
          exact hEq ▸ hxV
      · exact fun hyV ↦ ⟨y, hyV, rfl⟩
    refine ⟨CompactHausdorff.ClosedQuotient.quot (F := F) '' V,
      (image_subset_iff.2 hVU).trans hWW', ?_, ?_, ?_⟩
    · rw [CompactHausdorff.ClosedQuotient.isOpen_iff, hpre]
      exact hVo
    · obtain ⟨x₀, hx₀F⟩ := hFne
      exact ⟨x₀, hFV hx₀F, (CompactHausdorff.ClosedQuotient.quot_eq_pt_iff x₀).2 hx₀F⟩
    · obtain ⟨x₀, hx₀F⟩ := hFne
      let S : Set (Set (CompactHausdorff.ClosedQuotient X F)) :=
        (fun x : X ↦ CompactHausdorff.ClosedQuotient.quot (F := F) ''
          connectedComponentIn (CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W) x) '' F
      have hEq : CompactHausdorff.ClosedQuotient.quot (F := F) '' V = ⋃₀ S := by
        ext w
        simp only [V, S, mem_image, mem_iUnion, mem_sUnion, exists_prop]
        constructor
        · rintro ⟨x, ⟨i, hi, hx⟩, rfl⟩
          exact ⟨_, ⟨i, hi, rfl⟩, x, hx, rfl⟩
        · rintro ⟨_, ⟨i, hi, rfl⟩, x, hx, rfl⟩
          exact ⟨x, ⟨i, hi, hx⟩, rfl⟩
      rw [hEq]
      refine ⟨⟨CompactHausdorff.ClosedQuotient.pt, mem_sUnion.2 ⟨_, ⟨x₀, hx₀F, rfl⟩,
        ⟨x₀, mem_connectedComponentIn (hFU hx₀F),
          (CompactHausdorff.ClosedQuotient.quot_eq_pt_iff x₀).2 hx₀F⟩⟩⟩, ?_⟩
      refine isPreconnected_sUnion CompactHausdorff.ClosedQuotient.pt S ?_ ?_
      · rintro _ ⟨x, hxF, rfl⟩
        exact ⟨x, mem_connectedComponentIn (hFU hxF),
          (CompactHausdorff.ClosedQuotient.quot_eq_pt_iff x).2 hxF⟩
      · rintro _ ⟨x, hxF, rfl⟩
        exact (isConnected_connectedComponentIn_iff.2 (hFU hxF)).isPreconnected.image _
          CompactHausdorff.ClosedQuotient.continuous_quot.continuousOn
  | some y =>
    have hO : IsOpen (CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W \ F) := hUo.sdiff hFc
    have hyO : y.val ∈ CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W \ F := by
      refine ⟨?_, y.property⟩
      change CompactHausdorff.ClosedQuotient.quot (F := F) y.val ∈ W
      rw [CompactHausdorff.ClosedQuotient.quot_of_notMem y.property]
      exact hzW
    let V : Set X :=
      connectedComponentIn (CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W \ F) y.val
    have hVo : IsOpen V := hO.connectedComponentIn
    have hVO : V ⊆ CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W \ F :=
      connectedComponentIn_subset _ _
    have hpre : CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹'
        (CompactHausdorff.ClosedQuotient.quot (F := F) '' V) = V := by
      ext u
      constructor
      · rintro ⟨v, hvV, hvu⟩
        have hvF : v ∉ F := (hVO hvV).2
        have huF : u ∉ F := fun huF ↦
          hvF ((CompactHausdorff.ClosedQuotient.quot_eq_pt_iff v).1
            (hvu.trans ((CompactHausdorff.ClosedQuotient.quot_eq_pt_iff u).2 huF)))
        rw [CompactHausdorff.ClosedQuotient.quot_of_notMem hvF,
          CompactHausdorff.ClosedQuotient.quot_of_notMem huF] at hvu
        have hEq : v = u := congrArg Subtype.val (CompactHausdorff.ClosedQuotient.of_injective hvu)
        exact hEq ▸ hvV
      · exact fun huV ↦ ⟨u, huV, rfl⟩
    refine ⟨CompactHausdorff.ClosedQuotient.quot (F := F) '' V,
      (image_subset_iff.2 (hVO.trans sdiff_subset)).trans hWW', ?_, ?_, ?_⟩
    · rw [CompactHausdorff.ClosedQuotient.isOpen_iff, hpre]
      exact hVo
    · exact ⟨y.val, mem_connectedComponentIn hyO,
        CompactHausdorff.ClosedQuotient.quot_of_notMem y.property⟩
    · exact (isConnected_connectedComponentIn_iff.2 hyO).image _
        CompactHausdorff.ClosedQuotient.continuous_quot.continuousOn

/-- `HellyModDoubleArrow.Space` is locally connected. -/
theorem hellyModDoubleArrow_locallyConnectedSpace :
    LocallyConnectedSpace HellyModDoubleArrow.Space := by
  have := Helly.locallyInjectivelyPathConnectedSpace
  exact closedQuotient_locallyConnectedSpace HellyModDoubleArrow.isClosed_doubleArrow
    HellyModDoubleArrow.nonempty_doubleArrow

/-! ### 5. `DoubleArrow × DoubleArrow` is not completely normal -/

/-- `DoubleArrow × DoubleArrow` is not completely normal: it is separable, yet the antidiagonal
`{(upper x, upper (1 - x)) | x ∈ (0, 1)}` is a discrete subspace of cardinality continuum. -/
theorem doubleArrow_prod_not_completelyNormalSpace :
    ¬CompletelyNormalSpace (DoubleArrow × DoubleArrow) := by
  let mkI (x : Ioo (0 : ℝ) 1) : I := ⟨x.val, x.property.1.le, x.property.2.le⟩
  let mkI' (x : Ioo (0 : ℝ) 1) : I :=
    ⟨1 - x.val, by linarith [x.property.2], by linarith [x.property.1]⟩
  have hlt1 : ∀ x : Ioo (0 : ℝ) 1, mkI x < 1 := fun x ↦ Subtype.coe_lt_coe.2 x.property.2
  have hgt0 : ∀ x : Ioo (0 : ℝ) 1, 0 < mkI x := fun x ↦ Subtype.coe_lt_coe.2 x.property.1
  have hlt1' : ∀ x : Ioo (0 : ℝ) 1, mkI' x < 1 := fun x ↦
    Subtype.coe_lt_coe.2 (show (1 - x.val : ℝ) < 1 by linarith [x.property.1])
  have hgt0' : ∀ x : Ioo (0 : ℝ) 1, 0 < mkI' x := fun x ↦
    Subtype.coe_lt_coe.2 (show (0 : ℝ) < 1 - x.val by linarith [x.property.2])
  let f : Ioo (0 : ℝ) 1 → DoubleArrow × DoubleArrow := fun x ↦
    (DoubleArrow.upper (mkI x) (hlt1 x), DoubleArrow.upper (mkI' x) (hlt1' x))
  have hfinj : Injective f := by
    intro x y h
    have h1 := congrArg (fun p : DoubleArrow × DoubleArrow ↦ DoubleArrow.proj p.1) h
    simp only [f, DoubleArrow.proj_upper] at h1
    have h1val : (mkI x : ℝ) = (mkI y : ℝ) := congrArg Subtype.val h1
    exact Subtype.ext h1val
  let S : Set (DoubleArrow × DoubleArrow) := range f
  have hSdisc : DiscreteTopology S := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, x, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨Ioi (DoubleArrow.lower (mkI x) (hgt0 x)) ×ˢ Ioi (DoubleArrow.lower (mkI' x) (hgt0' x)),
      isOpen_Ioi.prod isOpen_Ioi, ?_⟩
    ext ⟨q, y, rfl⟩
    simp only [mem_preimage, mem_prod, mem_Ioi, mem_singleton_iff]
    constructor
    · rintro ⟨hp1, hp2⟩
      have hle1 : x.val ≤ y.val := by
        have hlt : toLex (mkI x, false) < toLex (mkI y, true) := hp1
        rcases Prod.Lex.toLex_lt_toLex.1 hlt with h1 | ⟨h1, _⟩
        · exact (Subtype.coe_lt_coe.1 h1).le
        · exact (congrArg Subtype.val h1).le
      have hle2 : 1 - x.val ≤ 1 - y.val := by
        have hlt : toLex (mkI' x, false) < toLex (mkI' y, true) := hp2
        rcases Prod.Lex.toLex_lt_toLex.1 hlt with h1 | ⟨h1, _⟩
        · exact (Subtype.coe_lt_coe.1 h1).le
        · exact (congrArg Subtype.val h1).le
      have hxy : y = x := Subtype.ext (by linarith)
      exact Subtype.ext (congrArg f hxy)
    · intro hEq
      obtain rfl : y = x := hfinj (congrArg Subtype.val hEq)
      exact ⟨Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, Bool.false_lt_true⟩),
        Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, Bool.false_lt_true⟩)⟩
  have hcard : 𝔠 ≤ #S := by
    rw [Cardinal.mk_range_eq f hfinj, Cardinal.mk_Ioo_real zero_lt_one]
  exact not_completelyNormalSpace_of_continuum_le_mk (s := S) hcard

/-! ### 6. The `Σ`-product `SigmaUnitInterval` inside `[0, 1]^{ω₁}` -/

/-- The `Σ`-product of `[0, 1]` indexed by `ω₁`: functions `OmegaOne → unitInterval` with countable
support, equipped with the subspace topology from the product topology. -/
abbrev SigmaUnitInterval : Type :=
  {f : OmegaOne → I // {α : OmegaOne | f α ≠ 0}.Countable}

namespace SigmaUnitInterval

/-- The zero function belongs to `SigmaUnitInterval`. -/
def zero : SigmaUnitInterval :=
  ⟨fun _ ↦ 0, by simp⟩

instance instNonempty : Nonempty SigmaUnitInterval := ⟨zero⟩

/-- `SigmaUnitInterval` is locally connected (every basic open box is convex, hence path
connected). -/
theorem locallyConnectedSpace : LocallyConnectedSpace SigmaUnitInterval := by
  classical
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x W hW'
  rw [nhds_subtype_eq_comap, nhds_pi, Filter.mem_comap] at hW'
  obtain ⟨S, hS, hSW⟩ := hW'
  rw [Filter.mem_pi'] at hS
  obtain ⟨F, t, ht, hFt⟩ := hS
  have hball : ∀ α : OmegaOne, ∃ δ : ℝ, 0 < δ ∧ Metric.ball (x.val α) δ ⊆ t α := fun α ↦
    Metric.mem_nhds_iff.1 (ht α)
  choose δ hδpos hδsub using hball
  let U : Set SigmaUnitInterval :=
    Subtype.val ⁻¹' Set.pi (F : Set OmegaOne) (fun α ↦ Metric.ball (x.val α) (δ α))
  have hUo : IsOpen U :=
    (isOpen_set_pi F.finite_toSet fun _ _ ↦ Metric.isOpen_ball).preimage continuous_subtypeVal
  have hxU : x ∈ U := fun α _ ↦ Metric.mem_ball_self (hδpos α)
  have hUW : U ⊆ W := fun y hy ↦ hSW (hFt fun α hα ↦ hδsub α (hy α hα))
  refine ⟨U, hUW, hUo, hxU, IsPathConnected.isConnected ⟨x, hxU, fun y hy ↦ ?_⟩⟩
  let γ : I → SigmaUnitInterval := fun u ↦
    ⟨fun α ↦ ⟨(1 - (u : ℝ)) * (x.val α : ℝ) + (u : ℝ) * (y.val α : ℝ),
      add_nonneg (mul_nonneg (sub_nonneg.2 u.property.2) (x.val α).property.1)
        (mul_nonneg u.property.1 (y.val α).property.1),
      by nlinarith [u.property.1, u.property.2, (x.val α).property.2, (y.val α).property.2]⟩,
      (x.property.union y.property).mono fun α hα ↦ by
        by_contra h
        rcases not_or.1 h with ⟨h1, h2⟩
        simp only [mem_ofPred_eq, not_not] at h1 h2
        apply hα
        ext
        simp [h1, h2]⟩
  have hγcont : Continuous γ := by
    refine Continuous.subtype_mk (continuous_pi fun α ↦ Continuous.subtype_mk ?_ _) _
    exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)
  refine ⟨⟨⟨γ, hγcont⟩, ?_, ?_⟩, fun u α hα ↦ ?_⟩
  · ext α; simp [γ]
  · ext α; simp [γ]
  · have hyα : |(y.val α : ℝ) - (x.val α : ℝ)| < δ α := by
      simpa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using hy α hα
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |(1 - (u : ℝ)) * (x.val α : ℝ) + (u : ℝ) * (y.val α : ℝ) - (x.val α : ℝ)| < δ α
    have hEq : (1 - (u : ℝ)) * (x.val α : ℝ) + (u : ℝ) * (y.val α : ℝ) - (x.val α : ℝ) =
        (u : ℝ) * ((y.val α : ℝ) - (x.val α : ℝ)) := by ring
    rw [hEq, abs_mul, abs_of_nonneg u.property.1]
    calc (u : ℝ) * |(y.val α : ℝ) - (x.val α : ℝ)|
        ≤ 1 * |(y.val α : ℝ) - (x.val α : ℝ)| :=
          mul_le_mul_of_nonneg_right u.property.2 (abs_nonneg _)
      _ = |(y.val α : ℝ) - (x.val α : ℝ)| := one_mul _
      _ < δ α := hyα

/-- `SigmaUnitInterval` is sequentially compact: the union of supports of a sequence is countable,
so the sequence lives in a compact metrizable cube `[0, 1]^S`. -/
theorem seqCompactSpace : SeqCompactSpace SigmaUnitInterval := by
  classical
  refine ⟨fun f _ ↦ ?_⟩
  let S : Set OmegaOne := ⋃ n : ℕ, {α : OmegaOne | (f n).val α ≠ 0}
  have hSc : S.Countable := countable_iUnion fun n ↦ (f n).property
  have : Countable S := hSc.to_subtype
  have : FirstCountableTopology (S → I) := inferInstance
  let g : ℕ → (S → I) := fun n α ↦ (f n).val α.val
  obtain ⟨lim, -, φ, hφ, hlim⟩ := SeqCompactSpace.isSeqCompact_univ (x := g) (fun _ ↦ mem_univ _)
  let L : SigmaUnitInterval :=
    ⟨fun α ↦ if h : α ∈ S then lim ⟨α, h⟩ else 0, hSc.mono fun α hα ↦ by
      by_contra hnot
      exact hα (by simp [hnot])⟩
  refine ⟨L, mem_univ _, φ, hφ, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro α
  by_cases hα : α ∈ S
  · have hcoord := (tendsto_pi_nhds.1 hlim) ⟨α, hα⟩
    simpa [L, hα, g, Function.comp_def] using hcoord
  · have hzero : ∀ k, (f (φ k)).val α = 0 := fun k ↦ by
      by_contra hne
      exact hα (mem_iUnion.2 ⟨φ k, hne⟩)
    have hEq : (fun k ↦ (f (φ k)).val α) = fun _ ↦ L.val α := funext fun k ↦ by
      simp [L, hα, hzero k]
    simpa only [Function.comp_def, hEq] using tendsto_const_nhds

/-- `SigmaUnitInterval` is not weakly locally compact: any compact neighbourhood of `0` is closed
in the Hausdorff cube `[0, 1]^{ω₁}`, yet its closure contains the function equal to `0` on a finite
set `F` and `1` everywhere else, which has uncountable support. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace SigmaUnitInterval := by
  classical
  intro h
  obtain ⟨K, hKc, hKnhd⟩ := h.exists_compact_mem_nhds zero
  rw [nhds_subtype_eq_comap, nhds_pi, Filter.mem_comap] at hKnhd
  obtain ⟨S, hS, hSK⟩ := hKnhd
  rw [Filter.mem_pi'] at hS
  obtain ⟨F, t, ht, hFt⟩ := hS
  let target : OmegaOne → I := fun α ↦ if α ∈ F then 0 else 1
  have hcl : target ∈ closure ((Subtype.val : SigmaUnitInterval → OmegaOne → I) '' K) := by
    rw [mem_closure_iff_nhds]
    intro W hW
    rw [nhds_pi, Filter.mem_pi'] at hW
    obtain ⟨G, u, hu, hGu⟩ := hW
    let y : SigmaUnitInterval :=
      ⟨fun α ↦ if α ∈ G \ F then 1 else 0,
        ((G \ F).finite_toSet.countable).mono fun α hα ↦ by
          by_contra hnot
          have hnot' : α ∉ G \ F := hnot
          exact hα (by simp [hnot'])⟩
    have hyK : y ∈ K := hSK (hFt fun α hαF ↦ by
      have hnot : α ∉ G \ F := fun h ↦ (Finset.mem_sdiff.1 h).2 hαF
      have hy0 : y.val α = 0 := by simp [y, hnot]
      rw [hy0]
      exact mem_of_mem_nhds (ht α))
    refine ⟨y.val, hGu fun α hαG ↦ ?_, ⟨y, hyK, rfl⟩⟩
    have hαG' : α ∈ G := Finset.mem_coe.1 hαG
    have hEq : y.val α = target α := by
      by_cases hαF : α ∈ F
      · simp [y, target, hαF]
      · simp [y, target, hαF, hαG']
    rw [hEq]
    exact mem_of_mem_nhds (hu α)
  have hclosed : IsClosed ((Subtype.val : SigmaUnitInterval → OmegaOne → I) '' K) :=
    (hKc.image continuous_subtypeVal).isClosed
  rw [hclosed.closure_eq] at hcl
  obtain ⟨z, -, hzEq⟩ := hcl
  have hct : {α : OmegaOne | target α ≠ 0}.Countable := hzEq ▸ z.property
  have hsub : (F : Set OmegaOne)ᶜ ⊆ {α : OmegaOne | target α ≠ 0} := fun α hα ↦ by
    have hα' : α ∉ F := hα
    change (if α ∈ F then (0 : I) else 1) ≠ 0
    simp [hα']
  have hcompl_ct : ((F : Set OmegaOne)ᶜ).Countable := hct.mono hsub
  have huniv_ct : (univ : Set OmegaOne).Countable := by
    rw [← union_compl_self (F : Set OmegaOne)]
    exact F.finite_toSet.countable.union hcompl_ct
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable huniv_ct
  obtain ⟨γ, hγ⟩ := exists_gt β
  exact hγ.not_ge (hβ (mem_univ γ))

end SigmaUnitInterval

/-! ### 7. Punctured continuum cube `ContinuumCube \ {0}` and Jones's lemma -/

/-- **Jones's lemma** for normal spaces: a separable normal space has no closed discrete subspace
of cardinality at least `𝔠`. -/
theorem not_normalSpace_of_closed_discrete_continuum {X : Type*} [TopologicalSpace X]
    [SeparableSpace X] {s : Set X} (hs : IsClosed s) [DiscreteTopology s] (hmk : 𝔠 ≤ #s) :
    ¬NormalSpace X := by
  intro _
  obtain ⟨d, hd_ct, hd_dense⟩ := exists_countable_dense X
  have hcl : ∀ t : Set X, t ⊆ s → IsClosed t := fun t hts ↦ by
    rw [← closure_subset_iff_isClosed]
    exact fun x hx ↦ closure_inter_subset_of_discreteTopology hts
      ⟨hx, hs.closure_subset_iff.2 hts hx⟩
  have hsep (t : 𝒫 s) : SeparatedNhds t.val (s \ t.val) :=
    normal_separation (hcl t.val t.property) (hcl (s \ t.val) sdiff_subset)
      disjoint_sdiff_self_right
  choose U V hU hV hUs hVs hUV using hsep
  have hUd {t₁ t₂ : 𝒫 s} (h : U t₁ ∩ d = U t₂ ∩ d) : t₁.val ⊆ t₂.val := by
    by_contra ht
    rw [← sdiff_nonempty] at ht
    have hUVd := hd_dense.inter_open_nonempty _ ((hU t₁).inter (hV t₂)) <| ht.mono <|
      subset_inter (sdiff_subset.trans (hUs t₁))
        ((sdiff_subset_sdiff_left t₁.property).trans (hVs t₂))
    rw [inter_right_comm, h] at hUVd
    exact hUVd.not_disjoint <| disjoint_of_subset_left inter_subset_left (hUV t₂)
  have h_inj : Injective (U · ∩ d) := fun _ _ h ↦
    SetCoe.ext <| (hUd h).antisymm (hUd h.symm)
  have hpow : (2 : Cardinal) ^ #s ≤ 𝔠 := by
    calc (2 : Cardinal) ^ #s
        = #(𝒫 s) := (Cardinal.mk_powerset s).symm
      _ = #(range (U · ∩ d)) := (Cardinal.mk_range_eq _ h_inj).symm
      _ ≤ #(𝒫 d) := Cardinal.mk_le_mk_of_subset (range_subset_iff.2 fun _ ↦ inter_subset_right)
      _ = 2 ^ #d := Cardinal.mk_powerset d
      _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero hd_ct.le_aleph0
      _ = 𝔠 := Cardinal.two_power_aleph0
  exact ((#s).cantor.trans_le hpow).not_ge hmk

/-- The punctured continuum cube `ContinuumCube \ {0}`. -/
abbrev ContinuumCubePunctured : Type :=
  {x : ContinuumCube // x ≠ fun _ ↦ 0}

namespace ContinuumCubePunctured

/-- `{x : ContinuumCube | x ≠ 0}` is open in `ContinuumCube`. -/
theorem isOpen_carrier : IsOpen ({x : ContinuumCube | x ≠ fun _ ↦ 0}) :=
  isClosed_singleton.isOpen_compl

/-- `ContinuumCubePunctured` is weakly locally compact (open subspace of compact Hausdorff
`ContinuumCube`). -/
theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace ContinuumCubePunctured := by
  have : LocallyCompactSpace ContinuumCubePunctured :=
    isOpen_carrier.locallyCompactSpace
  infer_instance

/-- `ContinuumCubePunctured` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace ContinuumCubePunctured := by
  have : LocallyInjectivelyPathConnectedSpace ContinuumCube
      := ContinuumCube.locallyInjectivelyPathConnectedSpace
  exact isOpen_carrier.isOpenEmbedding_subtypeVal.locallyPathConnectedSpace

/-- `ContinuumCubePunctured` is separable. -/
theorem separableSpace : SeparableSpace ContinuumCubePunctured := by
  have : SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense ContinuumCube
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  have hVo : IsOpen ((Subtype.val : ContinuumCubePunctured → ContinuumCube) '' U) :=
    isOpen_carrier.isOpenEmbedding_subtypeVal.isOpenMap U hUo
  obtain ⟨y, ⟨z, hzU, rfl⟩, hyD⟩ := hDd.inter_open_nonempty _ hVo ⟨x.val, x, hxU, rfl⟩
  exact ⟨z, hzU, hyD⟩

/-- `ContinuumCubePunctured` is not normal: the standard basis vectors `{e_t | t ∈ [0, 1]}` form a
closed discrete subspace of cardinality continuum inside a separable space. -/
theorem not_normalSpace : ¬NormalSpace ContinuumCubePunctured := by
  classical
  have : SeparableSpace ContinuumCubePunctured := separableSpace
  let f : I → ContinuumCubePunctured := fun t ↦
    ⟨fun u ↦ if u = t then 1 else 0, fun h ↦ by
      have ht := congrFun h t
      simp at ht⟩
  have hfinj : Injective f := fun t₁ t₂ h ↦ by
    have hval := congrFun (congrArg Subtype.val h) t₁
    by_contra hne
    simp [f, hne] at hval
  let s : Set ContinuumCubePunctured := range f
  have hopen_coord : ∀ t : I, IsOpen {y : ContinuumCubePunctured | y.val t ≠ 0} := fun t ↦
    isClosed_singleton.isOpen_compl.preimage ((continuous_apply t).comp continuous_subtypeVal)
  have hsClosed : IsClosed s := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    have hne : ∃ t : I, x.val t ≠ 0 := by
      by_contra hall
      push Not at hall
      exact x.property (funext hall)
    obtain ⟨t, ht⟩ := hne
    refine ⟨{y : ContinuumCubePunctured | y.val t ≠ 0} \ {f t}, ?_,
      (hopen_coord t).sdiff isClosed_singleton, ⟨ht, fun hEq ↦ hx ⟨t, hEq.symm⟩⟩⟩
    rintro y ⟨hyt, hyne⟩ ⟨u, rfl⟩
    by_cases hut : u = t
    · exact hyne (congrArg f hut)
    · exact hyt (by simp [f, Ne.symm hut])
  have hsDisc : DiscreteTopology s := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, t, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨{y : ContinuumCubePunctured | y.val t ≠ 0}, hopen_coord t, ?_⟩
    ext ⟨_, u, rfl⟩
    simp only [mem_preimage, mem_ofPred_eq, mem_singleton_iff]
    constructor
    · intro hne
      by_contra hut
      exact hne (by simp [f, Ne.symm (fun h ↦ hut (Subtype.ext (congrArg f h)))])
    · intro hEq
      obtain rfl : u = t := hfinj (congrArg Subtype.val hEq)
      simp [f]
  have hcard : 𝔠 ≤ #s := by
    rw [Cardinal.mk_range_eq f hfinj, Cardinal.mk_unitInterval]
  exact not_normalSpace_of_closed_discrete_continuum hsClosed hcard

end ContinuumCubePunctured

end TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
