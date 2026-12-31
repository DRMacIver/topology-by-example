/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalGridFamilies
public import TopologyByExample.Theorems.NetworkValues

/-!
# Countable ordinals with two topologies

Use the construction from Deklan Webster's solution of TBE-OP-11279
with Cantor labels. Allowing all choices of the image of the endpoint
makes the space hyperconnected. The labels give a countable network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter TopologicalSpace Topology Cardinal

namespace TopologyByExample.OrdinalPair

noncomputable section


open OrdinalGrid (Label label OrdinalBlock)

/-- The set of countable ordinals together with its endpoint. -/
def Space := OnePoint OmegaOne

/-- The compact ordinal interval as a source. -/
def interval : OnePoint OmegaOne → Space := id

/-- The final ordinal. -/
def top := interval OnePoint.infty

/-- A countable ordinal in the space. -/
def base (a : OmegaOne) := interval a

/-- Identify the countable ordinals with their Cantor labels. -/
def codes := Equiv.ofInjective label label.injective

/-- The range of the labels as a second source. -/
def coded : range label → Space := base ∘ codes.symm

/-- Allow the endpoint to have any image. -/
def extend (p : Space) (z : OnePoint OmegaOne) : Space := z.elim p base

/-- Use all the extensions as well as the Cantor labels. -/
instance : TopologicalSpace Space where
  IsOpen U := (∀ p, IsOpen (extend p ⁻¹' U)) ∧ IsOpen (coded ⁻¹' U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, isOpen_univ⟩
  isOpen_inter _ _ h g := ⟨fun p ↦ (h.1 p).inter (g.1 p), h.2.inter g.2⟩
  isOpen_sUnion S h := by
    constructor
    · intro p
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1 p
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).2

instance : Nonempty Space := ⟨top⟩

theorem interval_inj : Function.Injective interval := Function.injective_id

theorem base_inj : Function.Injective base := interval_inj.comp OnePoint.coe_injective

theorem coded_inj : Function.Injective coded := base_inj.comp codes.symm.injective

@[simp] theorem top_ne_base (x : OmegaOne) : top ≠ base x := OnePoint.infty_ne_coe _

@[simp] theorem coded_codes (a : OmegaOne) : coded (codes a) = base a :=
  congrArg base (codes.symm_apply_apply a)

theorem cases (x : Space) : x = top ∨ ∃ a, x = base a := by
  induction x using OnePoint.rec with
  | infty => exact .inl rfl
  | coe a => exact .inr ⟨a, rfl⟩

theorem open_iff {U : Set Space} :
    IsOpen U ↔ (∀ p, IsOpen (extend p ⁻¹' U)) ∧ IsOpen (coded ⁻¹' U) := Iff.rfl

theorem closed_iff {A : Set Space} :
    IsClosed A ↔ (∀ p, IsClosed (extend p ⁻¹' A)) ∧ IsClosed (coded ⁻¹' A) := by
  simp only [← isOpen_compl_iff, open_iff, preimage_compl]

theorem extend_continuous (p : Space) : Continuous (extend p) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1 p

theorem interval_continuous : Continuous interval := by
  have he : interval = extend top := by
    funext z
    induction z using OnePoint.rec <;> rfl
  rw [he]
  exact extend_continuous top

theorem coded_continuous : Continuous coded := continuous_def.mpr fun _ h ↦ (open_iff.mp h).2

theorem isClosed_extensions {A : Set Space} (ha : IsCompact (base ⁻¹' A))
    (p : Space) : IsClosed (extend p ⁻¹' A) := by
  rw [← isOpen_compl_iff]
  refine OnePoint.isOpen_def.mpr ⟨fun _ ↦ ?_, ha.isClosed.isOpen_compl⟩
  change IsCompact (base ⁻¹' A)ᶜᶜ
  rwa [compl_compl]

instance : T1Space Space where
  t1 x := closed_iff.mpr
    ⟨isClosed_extensions ((finite_singleton x).preimage base_inj.injOn).isCompact,
      ((finite_singleton x).preimage coded_inj.injOn).isClosed⟩

instance : CompactSpace Space := by
  have hs : Function.Surjective interval := Function.surjective_id
  exact hs.compactSpace interval_continuous

theorem network : CountableNetwork Space := by
  apply CountableNetwork.of_two_pieces coded_continuous
    (continuous_const (X := Unit) (y := top))
  refine eq_univ_of_forall fun x ↦ ?_
  rcases cases x with rfl | ⟨a, rfl⟩
  · exact .inr ⟨(), rfl⟩
  · exact .inl ⟨codes a, coded_codes a⟩

theorem compactlyGenerated : CompactlyGeneratedSpace Space := by
  apply compactlyGeneratedSpace_of_isClosed
  intro A h
  refine closed_iff.mpr ⟨fun p ↦ h _ _ (extend_continuous p), IsSeqClosed.isClosed ?_⟩
  exact (ClosedBlocks.seqClosed_of_tests h).preimage coded_continuous.seqContinuous

/-- A simultaneous closed block is closed in the final topology. -/
theorem block_closed {A : Set OmegaOne} (ha : OrdinalBlock A) :
    IsClosed (base '' A) := by
  have h₁ : IsCompact (base ⁻¹' (base '' A)) := by
    rw [preimage_image_eq _ base_inj]
    exact ha.2.1
  obtain ⟨C, hc, he⟩ := ha.2.2
  have h₂ : coded ⁻¹' (base '' A) = (Subtype.val : range label → Label) ⁻¹' C := by
    ext b
    change base (codes.symm b) ∈ base '' A ↔ b.val ∈ C
    rw [base_inj.mem_set_image, he]
    change (codes (codes.symm b)).val ∈ C ↔ _
    rw [Equiv.apply_symm_apply]
  rw [closed_iff, h₂]
  exact ⟨isClosed_extensions h₁, hc.preimage continuous_subtypeVal⟩

end

end TopologyByExample.OrdinalPair
